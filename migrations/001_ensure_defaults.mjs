'use strict';
/**
 * Migration 001 — Ensure safe baseline multi-tenant metadata fields exist.
 * Idempotent & backward-compatible: uses merge writes and never overwrites
 * existing client data, branding, or student records.
 */
export async function up({ db, admin, libraryId }) {
  const libRef = db.collection('libraries').doc(libraryId);
  const snap = await libRef.get();
  if (!snap.exists) {
    console.log(`[001_ensure_defaults] libraries/${libraryId} does not exist yet — skipping safely.`);
    return;
  }

  const data = snap.data() || {};
  const patch = {};
  if (typeof data.defaultGraceDays !== 'number') patch.defaultGraceDays = 3;
  if (typeof data.maxBranches !== 'number') patch.maxBranches = 1;
  if (!data.schemaVersion) patch.schemaVersion = 1;

  if (Object.keys(patch).length > 0) {
    patch.migratedAt = admin.firestore.FieldValue.serverTimestamp();
    await libRef.set(patch, { merge: true });
    console.log(`[001_ensure_defaults] Patched libraries/${libraryId}:`, Object.keys(patch));
  } else {
    console.log(`[001_ensure_defaults] libraries/${libraryId} already compliant.`);
  }
}
