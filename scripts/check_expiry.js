/**
 * Daily Membership Expiry Check Script
 * Runs via GitHub Actions — FREE (no Blaze plan needed).
 *
 * Uses the unified `planEndDate` (falling back to legacy `validTo`) and
 * 3-tier grace period rules (`grace_period` overrides -> plan -> library default),
 * and skips libraries already maintained within the last 12 hours by Cloud Scheduler
 * so Firebase Spark and Blaze setups never conflict.
 */

'use strict';

const admin = require('firebase-admin');

if (!process.env.FIREBASE_SERVICE_ACCOUNT) {
  console.error('FIREBASE_SERVICE_ACCOUNT secret is not configured.');
  process.exit(1);
}

const serviceAccount = JSON.parse(process.env.FIREBASE_SERVICE_ACCOUNT);

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

const db = admin.firestore();

function parseDateValue(raw) {
  if (!raw) return null;
  if (typeof raw.toDate === 'function') return raw.toDate();
  if (typeof raw === 'string' || typeof raw === 'number') {
    const parsed = new Date(raw);
    return isNaN(parsed.getTime()) ? null : parsed;
  }
  return null;
}

async function sendAdminFcmPush(libraryId, adminFcmToken, title, body, data = {}) {
  const safeLibId = String(libraryId || '').replace(/[^a-zA-Z0-9-_.~%]/g, '_');
  const payload = {
    notification: { title, body },
    android: {
      priority: 'high',
      notification: {
        channelId: 'fee_alerts',
        sound: 'default',
      },
    },
    data: Object.fromEntries(
      Object.entries({ libraryId: String(libraryId || ''), ...data }).map(([k, v]) => [k, String(v ?? '')])
    ),
  };
  if (adminFcmToken && String(adminFcmToken).trim()) {
    try {
      await admin.messaging().send({ token: String(adminFcmToken).trim(), ...payload });
    } catch (_) {}
  }
  if (safeLibId) {
    try {
      await admin.messaging().send({ topic: `admin-${safeLibId}`, ...payload });
    } catch (_) {}
  }
}

async function sendFreeTelegramMessage(botToken, chatId, text) {
  if (!botToken || !chatId || !text) return;
  try {
    await fetch(`https://api.telegram.org/bot${botToken}/sendMessage`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        chat_id: chatId,
        text,
        parse_mode: 'HTML',
        disable_web_page_preview: true,
      }),
    });
  } catch (err) {
    console.warn('Telegram send failed (non-fatal):', err?.message || err);
  }
}

async function getCommsConfig(libraryId) {
  let rules = {};
  let channels = {};
  let secrets = {};
  try {
    const [commsDoc, secretDoc] = await Promise.all([
      db.collection(`libraries/${libraryId}/settings`).doc('communications').get(),
      db.collection(`libraries/${libraryId}/admin_secrets`).doc('communications').get(),
    ]);
    if (commsDoc.exists) {
      const cData = commsDoc.data() || {};
      rules = cData.rules || {};
      channels = cData.channels || {};
    }
    if (secretDoc.exists) {
      secrets = secretDoc.data() || {};
    }
  } catch (_) {}
  return { rules, channels, secrets };
}

async function runExpiryCheck() {
  console.log('Starting daily membership expiry check...');
  console.log('Time (UTC):', new Date().toISOString());
  console.log('Time (IST):', new Date().toLocaleString('en-IN', { timeZone: 'Asia/Kolkata' }));

  const nowDate = new Date();
  const nowTs = admin.firestore.Timestamp.fromDate(nowDate);

  try {
    const librariesSnap = await db.collection('libraries').get();
    let grandTotalExpired = 0;
    let grandTotalGrace = 0;
    let grandReleasedSeats = 0;

    for (const libraryDoc of librariesSnap.docs) {
      const libraryId = libraryDoc.id;
      const libData = libraryDoc.data() || {};
      const libraryName = libData.name ?? libraryId;

      // Avoid clobbering active Cloud Functions maintenance if it already ran recently
      const lastReport = libData.lastMaintenanceReport || {};
      const lastRunDate = parseDateValue(libData.lastAutomationRunAt || lastReport.runAt);
      if (
        lastReport.source === 'cloud_function_scheduler' &&
        lastRunDate &&
        nowDate.getTime() - lastRunDate.getTime() < 12 * 60 * 60 * 1000
      ) {
        console.log(`[${libraryName}] Skipping: Cloud Scheduler already ran at ${lastRunDate.toISOString()}.`);
        continue;
      }

      const { rules: commsRules, channels: commsChannels, secrets: commsSecrets } =
        await getCommsConfig(libraryId);

      // 1) Release expired registration soft-locks using per-library seatHoldMinutes (free Spark seat cleanup)
      let expiredHoldsReleased = 0;
      if (commsRules.waitlistCascade !== false) {
        try {
          const sectionsSnap = await db.collection(`libraries/${libraryId}/sections`).get();
          for (const secDoc of sectionsSnap.docs) {
            const seatsSnap = await secDoc.ref
              .collection('seats')
              .where('status', '==', 'reserved')
              .get();
            for (const seatDoc of seatsSnap.docs) {
              const sData = seatDoc.data() || {};
              const exp = parseDateValue(sData.reservationExpiresAt);
              if (exp && exp <= nowDate) {
                expiredHoldsReleased++;
                await seatDoc.ref.update({
                  status: 'available',
                  reservationType: admin.firestore.FieldValue.delete(),
                  reservedCandidateId: admin.firestore.FieldValue.delete(),
                  reservedCandidateName: admin.firestore.FieldValue.delete(),
                  reservationExpiresAt: admin.firestore.FieldValue.delete(),
                  updatedAt: nowTs,
                });
              }
            }
          }
        } catch (_) {}
      }

      if (commsRules.autoExpiryGrace === false) {
        console.log(`[${libraryName}] Auto expiry/grace paused in Communications Hub (released ${expiredHoldsReleased} expired holds).`);
      }

      let globalGraceDays = typeof libData.defaultGraceDays === 'number' ? libData.defaultGraceDays : 3;
      let planGraceOverrides = {};
      try {
        const graceDoc = await db.collection(`libraries/${libraryId}/settings`).doc('grace_period').get();
        if (graceDoc.exists) {
          const gData = graceDoc.data() || {};
          if (typeof gData.defaultDays === 'number' && gData.defaultDays >= 0) {
            globalGraceDays = gData.defaultDays;
          }
          if (gData.planOverrides && typeof gData.planOverrides === 'object') {
            planGraceOverrides = gData.planOverrides;
          }
        }
      } catch (_) {}

      const plansMap = {};
      try {
        const plansSnap = await db.collection(`libraries/${libraryId}/plans`).get();
        plansSnap.forEach((p) => {
          plansMap[p.id] = p.data() || {};
        });
      } catch (_) {}

      let autoReleaseSeat = true;
      try {
        const cancelDoc = await db.collection(`libraries/${libraryId}/settings`).doc('cancellation_policy').get();
        if (cancelDoc.exists && cancelDoc.data()?.autoReleaseSeat === false) {
          autoReleaseSeat = false;
        }
      } catch (_) {}

      const studentsSnap = commsRules.autoExpiryGrace === false
        ? { docs: [], size: 0 }
        : await db
            .collection(`libraries/${libraryId}/students`)
            .where('membershipStatus', 'in', ['active', 'grace'])
            .get();

      let libraryExpired = 0;
      let libraryGrace = 0;
      let libraryReleased = 0;

      const commits = [];
      let batch = db.batch();
      let opCount = 0;

      const queueOp = (fn) => {
        fn(batch);
        opCount++;
        if (opCount >= 450) {
          commits.push(batch.commit());
          batch = db.batch();
          opCount = 0;
        }
      };

      for (const sDoc of studentsSnap.docs) {
        const data = sDoc.data() || {};
        const planEnd = parseDateValue(data.planEndDate || data.validTo);
        if (!planEnd) continue;

        let studentGraceDays = globalGraceDays;
        if (data.planId) {
          if (typeof planGraceOverrides[data.planId] === 'number') {
            studentGraceDays = planGraceOverrides[data.planId];
          } else if (plansMap[data.planId] && typeof plansMap[data.planId].gracePeriodDays === 'number') {
            studentGraceDays = plansMap[data.planId].gracePeriodDays;
          }
        }

        const parsedGraceEnd = parseDateValue(data.graceEndDate);
        const graceEnd =
          parsedGraceEnd && parsedGraceEnd > planEnd
            ? parsedGraceEnd
            : new Date(planEnd.getTime() + studentGraceDays * 24 * 60 * 60 * 1000);

        const currentStatus = (data.membershipStatus || 'active').toLowerCase();

        if (nowDate >= graceEnd) {
          libraryExpired++;
          const studentUpdate = {
            membershipStatus: 'expired',
            updatedAt: nowTs,
          };

          if (autoReleaseSeat && data.seatId && data.sectionId) {
            libraryReleased++;
            const seatRef = db
              .collection(`libraries/${libraryId}/sections/${data.sectionId}/seats`)
              .doc(data.seatId);
            queueOp((b) =>
              b.update(seatRef, {
                status: 'available',
                studentId: null,
                studentName: admin.firestore.FieldValue.delete(),
                assignedAt: admin.firestore.FieldValue.delete(),
                vacatedAt: nowTs,
                updatedAt: nowTs,
              })
            );
            studentUpdate.seatId = null;
            studentUpdate.sectionId = null;
            studentUpdate.previousSeatId = data.seatId;
            studentUpdate.previousSectionId = data.sectionId;
          }

          queueOp((b) => b.update(sDoc.ref, studentUpdate));
        } else if (nowDate > planEnd && nowDate < graceEnd && currentStatus === 'active') {
          libraryGrace++;
          queueOp((b) =>
            b.update(sDoc.ref, {
              membershipStatus: 'grace',
              graceEndDate: admin.firestore.Timestamp.fromDate(graceEnd),
              updatedAt: nowTs,
            })
          );
        }
      }

      if (opCount > 0) {
        commits.push(batch.commit());
      }
      if (commits.length > 0) {
        await Promise.all(commits);
      }

      // 4) DPDP Act 2023 — Optional ID Photo Auto-Purge (preserves kycVerified + last 4 digits)
      let purgedIdPhotos = 0;
      try {
        const privacyDoc = await db.collection(`libraries/${libraryId}/settings`).doc('privacy').get();
        if (privacyDoc.exists) {
          const pData = privacyDoc.data() || {};
          const retentionDays = typeof pData.idPhotoRetentionDays === 'number' ? pData.idPhotoRetentionDays : 0;
          const purgeOnArchive = pData.purgeOnArchive !== false;
          if (retentionDays > 0 || purgeOnArchive) {
            const allStudentsSnap = await db.collection(`libraries/${libraryId}/students`).get();
            const purgeBatch = db.batch();
            let purgeOps = 0;
            for (const stDoc of allStudentsSnap.docs) {
              const st = stDoc.data() || {};
              const hasFront = typeof st.govIdImageUrl === 'string' && st.govIdImageUrl.trim().length > 0;
              const hasBack = typeof st.govIdBackImageUrl === 'string' && st.govIdBackImageUrl.trim().length > 0;
              if (!hasFront && !hasBack) continue;
              const status = String(st.membershipStatus || '').toLowerCase();
              const isArchived = status === 'archived' || status === 'deleted' || st.deletedAt != null;
              let shouldPurge = purgeOnArchive && isArchived;
              if (!shouldPurge && retentionDays > 0 && st.kycVerified === true) {
                const verifiedAt = parseDateValue(st.kycVerifiedAt || st.admissionDate || st.createdAt);
                if (verifiedAt) {
                  const ageDays = (nowDate.getTime() - verifiedAt.getTime()) / (24 * 60 * 60 * 1000);
                  if (ageDays >= retentionDays) shouldPurge = true;
                }
              }
              if (shouldPurge) {
                purgeBatch.update(stDoc.ref, {
                  govIdImageUrl: '',
                  govIdBackImageUrl: null,
                  govIdPurgedAt: nowTs,
                  updatedAt: nowTs,
                });
                purgeOps++;
                purgedIdPhotos++;
              }
            }
            if (purgeOps > 0) await purgeBatch.commit();
            if (purgedIdPhotos > 0) {
              console.log(`[${libraryName}] Auto-purged raw ID photos for ${purgedIdPhotos} student(s) (retention=${retentionDays}d).`);
            }
          }
        }
      } catch (privacyErr) {
        console.warn(`[${libraryName}] ID photo auto-purge warning:`, privacyErr.message);
      }

      await db.collection('libraries').doc(libraryId).set(
        {
          lastAutomationRunAt: nowDate.toISOString(),
          lastMaintenanceReport: {
            runAt: nowDate.toISOString(),
            totalChecked: studentsSnap.size,
            totalGrace: libraryGrace,
            totalExpired: libraryExpired,
            totalReleasedSeats: libraryReleased,
            purgedIdPhotos,
            source: 'github_actions_cron',
          },
        },
        { merge: true }
      );

      if (libraryExpired > 0 || libraryGrace > 0) {
        await db.collection(`libraries/${libraryId}/notifications`).add({
          title: 'Daily Expiry & Grace Sync Complete',
          body: `${libraryExpired} expired (${libraryReleased} seat(s) released), ${libraryGrace} moved to grace period.`,
          targetRole: 'admin',
          type: 'expiry_check',
          actionRoute: '/admin/home',
          expired: libraryExpired,
          grace: libraryGrace,
          releasedSeats: libraryReleased,
          createdAt: nowTs,
          read: false,
        });
      }

      // 2) Free Morning Briefing (8 AM IST) / Nightly Settlement (11 PM IST) Digest
      try {
        const istHour = Number(
          new Intl.DateTimeFormat('en-US', {
            timeZone: 'Asia/Kolkata',
            hour: '2-digit',
            hour12: false,
          }).format(nowDate)
        );
        const istDateKey = new Intl.DateTimeFormat('en-CA', {
          timeZone: 'Asia/Kolkata',
        }).format(nowDate);
        const isMorning = istHour < 14;
        const digestKey = isMorning ? `morning_${istDateKey}` : `nightly_${istDateKey}`;
        const digestAllowed = isMorning
          ? commsRules.morningBriefing !== false
          : commsRules.nightlySettlement !== false;

        if (digestAllowed && libData.lastFreeDigestKey !== digestKey) {
          const allStudentsSnap = await db.collection(`libraries/${libraryId}/students`).get();
          let activeCount = 0;
          let graceCount = 0;
          let expiringSoonCount = 0;
          const reminderDays = Math.min(Math.max(Number(libData.renewalReminderDays) || 7, 1), 30);
          const reminderWindowMs = reminderDays * 24 * 60 * 60 * 1000;

          for (const st of allStudentsSnap.docs) {
            const d = st.data() || {};
            const mStatus = (d.membershipStatus || '').toLowerCase();
            if (mStatus === 'active') activeCount++;
            if (mStatus === 'grace') graceCount++;
            const pEnd = parseDateValue(d.planEndDate || d.validTo);
            if (
              (mStatus === 'active' || mStatus === 'grace') &&
              pEnd &&
              pEnd >= nowDate &&
              pEnd.getTime() - nowDate.getTime() <= reminderWindowMs
            ) {
              expiringSoonCount++;
            }
          }

          const title = isMorning ? '☀️ Morning Library Briefing' : '🌙 Nightly Library Summary';

          // Weekly Backup Verification Digest (Sundays on Morning Briefing)
          let backupNote = '';
          if (isMorning && nowDate.getDay() === 0) {
            const lastBackup = parseDateValue(libData.lastBackupAt || libData.lastBackupDate);
            backupNote = lastBackup
              ? ` • Backup: ${lastBackup.toLocaleDateString('en-IN')}`
              : ' • Backup: Recommended this week';
          }

          // Owner Anomaly Detection Alert (high daily voids/deletes in audit_log)
          let anomalyCount = 0;
          if (!isMorning) {
            try {
              const dayAgoTs = admin.firestore.Timestamp.fromDate(new Date(nowDate.getTime() - 24 * 60 * 60 * 1000));
              const recentAuditSnap = await db
                .collection(`libraries/${libraryId}/audit_log`)
                .where('timestamp', '>=', dayAgoTs)
                .get();
              anomalyCount = recentAuditSnap.docs.filter((doc) => {
                const a = String(doc.data()?.action || '').toLowerCase();
                return a === 'voided' || a === 'deleted';
              }).length;
              if (anomalyCount >= 5) {
                const anomalyTitle = '⚠️ High Void / Delete Activity Alert';
                const anomalyBody = `${anomalyCount} voided/deleted actions recorded in the last 24 hours. Please review Audit Log.`;
                await db.collection(`libraries/${libraryId}/notifications`).add({
                  title: anomalyTitle,
                  body: anomalyBody,
                  targetRole: 'admin',
                  type: 'system_health',
                  actionRoute: '/admin/audit-log',
                  createdAt: nowTs,
                  read: false,
                });
                await sendAdminFcmPush(libraryId, libData.adminFcmToken, anomalyTitle, anomalyBody, {
                  type: 'system_health',
                  actionRoute: '/admin/audit-log',
                });
                if (commsChannels.telegramEnabled === true) {
                  const botToken = (commsSecrets.telegramBotToken || '').trim();
                  const chatId = (commsSecrets.telegramChatId || '').trim();
                  if (botToken && chatId) {
                    await sendFreeTelegramMessage(
                      botToken,
                      chatId,
                      `<b>${anomalyTitle} — ${libraryName}</b>\n${anomalyBody}`
                    );
                  }
                }
              }
            } catch (_) {}
          }

          const summaryBody =
            `Active: ${activeCount} • Grace: ${graceCount} • Expiring ≤${reminderDays}d: ${expiringSoonCount}` +
            (libraryExpired > 0 || libraryReleased > 0
              ? ` • Today Expired: ${libraryExpired}, Seats Released: ${libraryReleased}`
              : '') +
            backupNote +
            (anomalyCount >= 5 ? ` • ⚠️ ${anomalyCount} voids/deletes (24h)` : '');

          // Auto-mark older unread digest notifications as read so only the latest briefing stays unread.
          try {
            const oldDigests = await db
              .collection(`libraries/${libraryId}/notifications`)
              .where('type', '==', 'digest')
              .get();
            const unreadDocs = oldDigests.docs.filter((doc) => doc.data()?.read !== true);
            if (unreadDocs.length > 0) {
              const readBatch = db.batch();
              for (const doc of unreadDocs) {
                readBatch.update(doc.ref, { read: true });
              }
              await readBatch.commit();
            }
          } catch (e) {
            console.warn(`  ⚠️ Could not mark old digests read for ${libraryName}:`, e.message);
          }

          await db.collection(`libraries/${libraryId}/notifications`).add({
            title,
            body: summaryBody,
            targetRole: 'admin',
            type: 'digest',
            actionRoute: '/admin/home',
            createdAt: nowTs,
            read: false,
          });
          await sendAdminFcmPush(libraryId, libData.adminFcmToken, title, summaryBody, {
            type: 'digest',
            actionRoute: '/admin/home',
          });

          if (commsChannels.telegramEnabled === true) {
            const botToken = (commsSecrets.telegramBotToken || '').trim();
            const chatId = (commsSecrets.telegramChatId || '').trim();
            if (botToken && chatId) {
              await sendFreeTelegramMessage(
                botToken,
                chatId,
                `<b>${title} — ${libraryName}</b>\n${summaryBody}`
              );
            }
          }

          await db.collection('libraries').doc(libraryId).set(
            { lastFreeDigestKey: digestKey },
            { merge: true }
          );
        }
      } catch (digestErr) {
        console.warn(`[${libraryName}] Digest skipped:`, digestErr?.message || digestErr);
      }

      // 3) Free Database Invariant Audit (Alert-only -> Admin Bell + optional Telegram)
      try {
        const istDateKey = new Intl.DateTimeFormat('en-CA', {
          timeZone: 'Asia/Kolkata',
        }).format(nowDate);
        const [auditStudentsSnap, auditSectionsSnap] = await Promise.all([
          db.collection(`libraries/${libraryId}/students`).get(),
          db.collection(`libraries/${libraryId}/sections`).get(),
        ]);

        const studentMap = new Map();
        const activeDeskOwners = new Map();
        const seatLabelByKey = new Map();
        const discrepancies = [];

        const formatHumanSeatLabel = (seatId, sectionId, rawFallback) => {
          const mapped = seatLabelByKey.get(`${sectionId}:${seatId}`) || rawFallback || '';
          const clean = mapped
            .toString()
            .replace(/^(?:Desk|Seat)\s*#?\s*/i, '')
            .replace(/^#/, '')
            .trim();
          if (clean && !/_r\d+_c\d+$/i.test(clean)) return clean;
          const rcMatch = (seatId || '').toString().match(/_r(\d+)_c(\d+)$/i);
          if (rcMatch) {
            return `R${parseInt(rcMatch[1], 10) + 1}-C${parseInt(rcMatch[2], 10) + 1}`;
          }
          return clean || seatId;
        };

        const occupiedSeatsToCheck = [];
        for (const secDoc of auditSectionsSnap.docs) {
          const allSeatsSnap = await secDoc.ref.collection('seats').get();
          for (const seatDoc of allSeatsSnap.docs) {
            const seat = seatDoc.data() || {};
            const label = (seat.label || seat.seatNumber || '').toString().trim();
            if (label) {
              seatLabelByKey.set(`${secDoc.id}:${seatDoc.id}`, label);
            }
            if ((seat.status || '').toLowerCase() === 'occupied') {
              occupiedSeatsToCheck.push({ secId: secDoc.id, seatId: seatDoc.id, seat });
            }
          }
        }

        for (const stDoc of auditStudentsSnap.docs) {
          const s = stDoc.data() || {};
          studentMap.set(stDoc.id, s);
          const status = (s.membershipStatus || '').toLowerCase();
          const seatId = (s.seatId || '').toString().trim();
          const sectionId = (s.sectionId || '').toString().trim();
          const name = (s.name || 'Student').toString().trim();
          const humanLabel = seatId ? formatHumanSeatLabel(seatId, sectionId, s.seatLabel) : '';

          const frontUrl = (s.govIdImageUrl || '').toString().trim();
          const backUrl = (s.govIdBackImageUrl || '').toString().trim();
          const frontData = (s.govIdDataUrl || '').toString().trim();
          const backData = (s.govIdBackDataUrl || '').toString().trim();
          if ((frontUrl && backUrl && frontUrl === backUrl) || (frontData && backData && frontData === backData)) {
            await sDoc.ref.update({
              govIdBackImageUrl: admin.firestore.FieldValue.delete(),
              govIdBackDataUrl: admin.firestore.FieldValue.delete(),
              govIdBackFileName: admin.firestore.FieldValue.delete(),
              updatedAt: admin.firestore.FieldValue.serverTimestamp(),
            });
            console.log(`  Auto-cleaned duplicate Back Gov ID on student ${name} (${sDoc.id})`);
          }

          if ((status === 'inactive' || status === 'expired' || status === 'archived' || status === 'deleted') && seatId) {
            discrepancies.push(`Stale Desk #${humanLabel} on ${status} student ${name}`);
          } else if ((status === 'active' || status === 'grace') && seatId) {
            const deskKey = `${sectionId}:${seatId}`;
            if (activeDeskOwners.has(deskKey)) {
              discrepancies.push(`Duplicate Desk #${humanLabel} (${activeDeskOwners.get(deskKey)} & ${name})`);
            } else {
              activeDeskOwners.set(deskKey, name);
            }
          }
        }

        for (const item of occupiedSeatsToCheck) {
          const occId = (item.seat.studentId || '').toString().trim();
          const occStudent = occId ? studentMap.get(occId) : null;
          const occStatus = occStudent ? (occStudent.membershipStatus || '').toLowerCase() : '';
          if (!occId || !occStudent || (occStatus !== 'active' && occStatus !== 'grace')) {
            const label = formatHumanSeatLabel(item.seatId, item.secId, item.seat.label || item.seat.seatNumber || '');
            discrepancies.push(`Orphaned occupied Seat #${label}`);
          }
        }

        if (discrepancies.length > 0 && libData.lastHealthAuditAlertKey !== istDateKey) {
          const preview = discrepancies.slice(0, 2).join('; ');
          const extra = discrepancies.length > 2 ? ` (+${discrepancies.length - 2} more)` : '';
          await db.collection(`libraries/${libraryId}/notifications`).add({
            title: `⚠️ ${discrepancies.length} Database Discrepanc${discrepancies.length === 1 ? 'y' : 'ies'} Detected`,
            body: `${preview}${extra}. Open System Diagnostics → Auto-Healer to fix.`,
            targetRole: 'admin',
            type: 'system_health',
            actionRoute: '/admin/maintenance',
            createdAt: nowTs,
            read: false,
          });

          if (commsChannels.telegramEnabled === true) {
            const botToken = (commsSecrets.telegramBotToken || '').trim();
            const chatId = (commsSecrets.telegramChatId || '').trim();
            if (botToken && chatId) {
              await sendFreeTelegramMessage(
                botToken,
                chatId,
                `<b>⚠️ System Health Alert — ${libraryName}</b>\n${discrepancies.length} discrepancy(s) found:\n• ${preview}${extra}\n\nOpen <b>More → System Diagnostics → Auto-Healer</b> to resolve.`
              );
            }
          }

          await db.collection('libraries').doc(libraryId).set(
            { lastHealthAuditAlertKey: istDateKey },
            { merge: true }
          );
        } else if (discrepancies.length === 0 && libData.lastHealthAuditAlertKey) {
          await db.collection('libraries').doc(libraryId).set(
            { lastHealthAuditAlertKey: admin.firestore.FieldValue.delete() },
            { merge: true }
          );
        }
      } catch (auditErr) {
        console.warn(`[${libraryName}] Invariant audit skipped:`, auditErr?.message || auditErr);
      }

      // 4) Daily Student Birthday Wishes & Admin Briefing (Once per IST Day)
      try {
        const istFmt = new Intl.DateTimeFormat('en-CA', { timeZone: 'Asia/Kolkata' });
        const istToday = istFmt.format(nowDate); // YYYY-MM-DD
        const [, todayMonth, todayDay] = istToday.split('-');

        if (libData.lastBirthdayCheckKey !== istToday) {
          const bdayStudentsSnap = await db.collection(`libraries/${libraryId}/students`).get();
          const birthdayScholars = [];

          for (const stDoc of bdayStudentsSnap.docs) {
            const s = stDoc.data() || {};
            const status = (s.membershipStatus || '').toLowerCase();
            if (status === 'archived' || status === 'deleted') continue;

            const dobDate = parseDateValue(s.dob);
            if (!dobDate) continue;
            const dobIst = istFmt.format(dobDate);
            const [, dobMonth, dobDay] = dobIst.split('-');
            if (dobMonth !== todayMonth || dobDay !== todayDay) continue;

            const studentName = (s.name || 'Scholar').toString().trim();
            const firstName = studentName.split(/\s+/)[0] || studentName;
            const seatLabel = (s.seatLabel || s.seatId || '').toString().trim();

            birthdayScholars.push({
              id: stDoc.id,
              name: studentName,
              seatLabel,
            });

            // Write personal in-app birthday wish for the student
            await db.collection(`libraries/${libraryId}/notifications`).add({
              title: `🎂 Happy Birthday, ${firstName}! 🎉`,
              body: `The entire team at ${libraryName} wishes you a joyful birthday filled with focus, good health, and success in your studies!`,
              targetRole: 'student',
              targetUserId: (s.userId || stDoc.id).toString(),
              type: 'birthday_wish',
              actionRoute: '/student/home',
              metadata: {
                studentId: stDoc.id,
                studentUserId: (s.userId || '').toString(),
              },
              createdAt: nowTs,
              read: false,
            });

            // Optional FCM push if token is available
            const fcmToken = (s.fcmToken || '').toString().trim();
            if (fcmToken) {
              try {
                await admin.messaging().send({
                  token: fcmToken,
                  notification: {
                    title: `🎂 Happy Birthday, ${firstName}! 🎉`,
                    body: `Warm wishes from ${libraryName}! Wishing you a bright and successful year ahead.`,
                  },
                  android: {
                    priority: 'high',
                    notification: {
                      channelId: 'announcements',
                      sound: 'default',
                    },
                  },
                  data: {
                    type: 'birthday_wish',
                    route: '/student/home',
                  },
                });
              } catch (_) {}
            }
          }

          if (birthdayScholars.length > 0) {
            const summaryNames = birthdayScholars
              .slice(0, 3)
              .map((b) => (b.seatLabel ? `${b.name} (${b.seatLabel})` : b.name))
              .join(', ');
            const extraCount = birthdayScholars.length > 3 ? ` +${birthdayScholars.length - 3} more` : '';

            await db.collection(`libraries/${libraryId}/notifications`).add({
              title: `🎂 ${birthdayScholars.length} Student Birthday${birthdayScholars.length > 1 ? 's' : ''} Today!`,
              body: `${summaryNames}${extraCount}. Tap to send a 1-tap WhatsApp birthday wish.`,
              targetRole: 'admin',
              type: 'birthday_alert',
              actionRoute: '/admin/home',
              createdAt: nowTs,
              read: false,
            });

            if (commsChannels.telegramEnabled === true) {
              const botToken = (commsSecrets.telegramBotToken || '').trim();
              const chatId = (commsSecrets.telegramChatId || '').trim();
              if (botToken && chatId) {
                await sendFreeTelegramMessage(
                  botToken,
                  chatId,
                  `<b>🎂 Today's Birthdays — ${libraryName}</b>\n${summaryNames}${extraCount}\n\nOpen the Admin Dashboard to send a 1-tap WhatsApp wish!`
                );
              }
            }
          }

          await db.collection('libraries').doc(libraryId).set(
            { lastBirthdayCheckKey: istToday },
            { merge: true }
          );
        }
      } catch (bdayErr) {
        console.warn(`[${libraryName}] Birthday check skipped:`, bdayErr?.message || bdayErr);
      }

      grandTotalExpired += libraryExpired;
      grandTotalGrace += libraryGrace;
      grandReleasedSeats += libraryReleased;
      console.log(
        `[${libraryName}] Expired: ${libraryExpired}, Grace: ${libraryGrace}, Seats Released: ${libraryReleased}.`
      );
    }

    console.log(
      `\nDone! Total: ${grandTotalExpired} expired, ${grandTotalGrace} grace, ${grandReleasedSeats} seats released across ${librariesSnap.size} library/libraries.`
    );
    process.exit(0);
  } catch (err) {
    console.error('Expiry check FAILED:', err);
    process.exit(1);
  }
}

runExpiryCheck();
