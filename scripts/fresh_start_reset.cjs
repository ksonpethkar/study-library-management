/**
 * Cozy Corner — Safe Day-1 Fresh Start Reset Script
 *
 * Erases ONLY test operational data while preserving:
 *   - Library profile (`libraries/{libId}`)
 *   - Hall & desk layout (`sections` & `seats` structure, reset to `available`)
 *   - Membership plans (`plans`)
 *   - All templates & policies (`settings/*` except `revenue_aggregate`)
 *   - Staff roles (`staff`) & Admin accounts
 *
 * Usage:
 *   node scripts/fresh_start_reset.cjs            # Dry-run preview (no writes)
 *   node scripts/fresh_start_reset.cjs --confirm  # Execute reset
 */

const fs = require('fs');
const path = require('path');
const os = require('os');
const dns = require('dns');
const { execSync } = require('child_process');

dns.setDefaultResultOrder('ipv4first');

const PROJECT_ID = 'study-lib-mgmt-2026';
const BASE_URL = `https://firestore.googleapis.com/v1/projects/${PROJECT_ID}/databases/(default)/documents`;
const IS_CONFIRM = process.argv.includes('--confirm');

const configFile = path.join(os.homedir(), '.config', 'configstore', 'firebase-tools.json');

function getToken() {
  if (fs.existsSync(configFile)) {
    try {
      const config = JSON.parse(fs.readFileSync(configFile, 'utf8'));
      return config.tokens?.access_token || null;
    } catch (_) {}
  }
  return null;
}

let token = getToken();

function refreshToken() {
  try {
    console.log('Refreshing Firebase CLI token...');
    execSync('npx firebase projects:list', { stdio: 'ignore' });
    token = getToken();
  } catch (e) {
    console.warn('Could not refresh token:', e.message);
  }
}

async function apiFetch(urlPath, options = {}, retried = false) {
  if (!token) refreshToken();
  if (!token) throw new Error('Firebase CLI token not found. Run `firebase login` first.');

  const url = urlPath.startsWith('http') ? urlPath : `${BASE_URL}${urlPath}`;
  const res = await fetch(url, {
    ...options,
    headers: {
      Authorization: `Bearer ${token}`,
      'Content-Type': 'application/json',
      ...(options.headers || {}),
    },
  });

  if (res.status === 401 && !retried) {
    refreshToken();
    return apiFetch(urlPath, options, true);
  }

  if (!res.ok) {
    const text = await res.text();
    throw new Error(`HTTP ${res.status} on ${urlPath}: ${text}`);
  }
  if (res.status === 204) return {};
  const text = await res.text();
  return text ? JSON.parse(text) : {};
}

async function listAllDocs(collectionPath) {
  const docs = [];
  let pageToken = '';
  do {
    const sep = collectionPath.includes('?') ? '&' : '?';
    const q = pageToken ? `${sep}pageSize=300&pageToken=${encodeURIComponent(pageToken)}` : `${sep}pageSize=300`;
    const data = await apiFetch(`/${collectionPath}${q}`);
    if (data.documents) docs.push(...data.documents);
    pageToken = data.nextPageToken || '';
  } while (pageToken);
  return docs;
}

function docRelPath(fullName) {
  const marker = '/documents/';
  const idx = fullName.indexOf(marker);
  return idx >= 0 ? fullName.slice(idx + marker.length) : fullName;
}

function fromVal(v) {
  if (!v) return null;
  if ('stringValue' in v) return v.stringValue;
  if ('integerValue' in v) return Number(v.integerValue);
  if ('doubleValue' in v) return Number(v.doubleValue);
  if ('booleanValue' in v) return v.booleanValue;
  return null;
}

async function deleteDoc(relPath) {
  if (!IS_CONFIRM) return;
  await apiFetch(`/${relPath}`, { method: 'DELETE' });
}

async function deleteCollection(collectionPath, subcollections = []) {
  const docs = await listAllDocs(collectionPath);
  let subDeleted = 0;
  for (const doc of docs) {
    const rel = docRelPath(doc.name);
    for (const sub of subcollections) {
      const subRes = await deleteCollection(`${rel}/${sub}`);
      subDeleted += subRes.deleted;
    }
    await deleteDoc(rel);
  }
  return { deleted: docs.length, subDeleted };
}

async function main() {
  console.log('============================================================');
  console.log(IS_CONFIRM
    ? '  COZY CORNER — EXECUTING DAY-1 FRESH START RESET'
    : '  COZY CORNER — DRY-RUN PREVIEW (NO DATA WILL BE MODIFIED)');
  console.log('============================================================\n');

  const libraries = await listAllDocs('libraries');
  console.log(`Found ${libraries.length} library document(s).\n`);

  for (const lib of libraries) {
    const libRel = docRelPath(lib.name);
    const libId = libRel.split('/')[1];
    const libName = fromVal(lib.fields?.name) || libId;
    console.log(`--- Library: ${libName} (${libId}) ---`);

    // 1. Delete operational test collections
    const targets = [
      { name: 'students', subs: ['wallet_transactions', 'student_alerts'] },
      { name: 'payments', subs: [] },
      { name: 'receipts', subs: [] },
      { name: 'requests', subs: [] },
      { name: 'waiting_list', subs: [] },
      { name: 'expenses', subs: [] },
      { name: 'feedback', subs: [] },
      { name: 'notifications', subs: [] },
      { name: 'admin_notifications', subs: [] },
      { name: 'audit_log', subs: [] },
      { name: 'announcements', subs: [] },
      { name: 'daily_backups', subs: [] },
      { name: 'recycle_bin', subs: [] },
    ];

    for (const t of targets) {
      const res = await deleteCollection(`${libRel}/${t.name}`, t.subs);
      const subNote = res.subDeleted > 0 ? ` (+${res.subDeleted} subdocs)` : '';
      console.log(`  ${IS_CONFIRM ? 'Deleted' : 'Would delete'} ${t.name.padEnd(16)}: ${res.deleted}${subNote}`);
    }

    // 2. Reset all seats to available
    const sections = await listAllDocs(`${libRel}/sections`);
    let seatResetCount = 0;
    for (const sec of sections) {
      const secRel = docRelPath(sec.name);
      const seats = await listAllDocs(`${secRel}/seats`);
      for (const seat of seats) {
        const seatRel = docRelPath(seat.name);
        const status = fromVal(seat.fields?.status);
        const hasOccupant = fromVal(seat.fields?.studentId) || fromVal(seat.fields?.studentName);
        if (status !== 'available' || hasOccupant) {
          seatResetCount++;
          if (IS_CONFIRM) {
            await apiFetch(
              `/${seatRel}?updateMask.fieldPaths=status&updateMask.fieldPaths=studentId&updateMask.fieldPaths=studentName&updateMask.fieldPaths=assignedAt&updateMask.fieldPaths=occupiedUntil&updateMask.fieldPaths=reservationType&updateMask.fieldPaths=reservationExpiresAt`,
              {
                method: 'PATCH',
                body: JSON.stringify({
                  fields: {
                    status: { stringValue: 'available' },
                    studentId: { nullValue: null },
                    studentName: { nullValue: null },
                    assignedAt: { nullValue: null },
                    occupiedUntil: { nullValue: null },
                    reservationType: { nullValue: null },
                    reservationExpiresAt: { nullValue: null },
                  },
                }),
              }
            );
          }
        }
      }
    }
    console.log(`  ${IS_CONFIRM ? 'Reset' : 'Would reset'} occupied/held seats: ${seatResetCount}`);

    // 3. Reset counters & revenue aggregate
    if (IS_CONFIRM) {
      await apiFetch(`/${libRel}/metadata/receiptCounter`, {
        method: 'PATCH',
        body: JSON.stringify({
          fields: {
            count: { integerValue: '0' },
            fyCounters: { mapValue: { fields: {} } },
          },
        }),
      });
      await apiFetch(`/${libRel}/metadata/studentCounter`, {
        method: 'PATCH',
        body: JSON.stringify({
          fields: {
            count: { integerValue: '0' },
          },
        }),
      });
      await apiFetch(`/${libRel}/settings/revenue_aggregate`, {
        method: 'PATCH',
        body: JSON.stringify({
          fields: {
            totalRevenue: { doubleValue: 0 },
            totalPayments: { integerValue: '0' },
            totalRefunds: { integerValue: '0' },
            monthlyRevenue: { mapValue: { fields: {} } },
          },
        }),
      });
      await apiFetch(`/${libRel}/settings/counters`, {
        method: 'PATCH',
        body: JSON.stringify({
          fields: {
            studentCounter: { integerValue: '0' },
            membershipCounter: { integerValue: '0' },
            receiptCounter: { integerValue: '0' },
            lastStudentSequence: { integerValue: '0' },
          },
        }),
      });
      // Reset student counter on root library doc if present
      await apiFetch(`/${libRel}?updateMask.fieldPaths=lastStudentSequence`, {
        method: 'PATCH',
        body: JSON.stringify({
          fields: {
            lastStudentSequence: { integerValue: '0' },
          },
        }),
      });
    }
    console.log(`  ${IS_CONFIRM ? 'Reset' : 'Would reset'} receiptCounter, studentCounter & revenue_aggregate -> 0\n`);
  }

  // 4. Clean root recycle_bin & root `users` docs where role == 'student' (preserve admin/staff)
  const rootBinRes = await deleteCollection('recycle_bin');
  console.log(`Root recycle_bin (${IS_CONFIRM ? 'deleted' : 'would delete'}): ${rootBinRes.deleted}`);

  const users = await listAllDocs('users');
  let studentUsersCount = 0;
  for (const u of users) {
    const role = (fromVal(u.fields?.role) || '').toLowerCase();
    if (role === 'student') {
      studentUsersCount++;
      if (IS_CONFIRM) {
        await deleteDoc(docRelPath(u.name));
      }
    }
  }
  console.log(`Root users/{uid} with role == 'student' (${IS_CONFIRM ? 'deleted' : 'would delete'}): ${studentUsersCount}`);
  console.log('\nNote: Firebase Authentication test student logins must still be removed in Firebase Console -> Authentication if you plan to reuse those emails.');
  if (!IS_CONFIRM) {
    console.log('\nTo execute this reset, run:\n  node scripts/fresh_start_reset.cjs --confirm\n');
  } else {
    console.log('\nFresh Start Reset complete!');
  }
}

main().catch((err) => {
  console.error('Reset failed:', err.message);
  process.exit(1);
});
