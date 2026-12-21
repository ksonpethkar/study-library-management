'use strict';
/**
 * Isolated Per-Tenant Database Migration Runner
 *
 * Usage:
 *   node scripts/migrate_tenant.mjs --project <projectId> --library <libraryId> [--dry-run]
 *
 * Security & Isolation:
 * - Connects to EXACTLY ONE Firebase project using GOOGLE_APPLICATION_CREDENTIALS
 *   (or Application Default Credentials provided by CI secrets).
 * - Never merges databases or reads another tenant's credentials.
 * - Tracks applied migrations inside `_system_migrations/{version}` so every
 *   migration is idempotent and independently auditable per organisation.
 */

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const migrationsDir = path.resolve(__dirname, '..', 'migrations');

function parseArgs(argv) {
  const args = { project: '', library: 'default_library', dryRun: false };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--project' && argv[i + 1]) args.project = argv[++i];
    else if (argv[i] === '--library' && argv[i + 1]) args.library = argv[++i];
    else if (argv[i] === '--dry-run') args.dryRun = true;
  }
  return args;
}

async function listMigrationFiles() {
  if (!fs.existsSync(migrationsDir)) return [];
  return fs
    .readdirSync(migrationsDir)
    .filter((f) => /^\d+_.*\.mjs$/.test(f))
    .sort();
}

async function main() {
  const { project, library, dryRun } = parseArgs(process.argv.slice(2));
  if (!project) {
    console.error('Error: --project <projectId> is required.');
    process.exit(1);
  }

  const files = await listMigrationFiles();
  if (files.length === 0) {
    console.log(`[migrate] ${project}: no versioned migrations found.`);
    return;
  }

  if (dryRun) {
    console.log(`[migrate][dry-run] Target project=${project}, library=${library}`);
    for (const f of files) {
      console.log(`  - Would evaluate migration: ${f}`);
    }
    return;
  }

  // Lazy-import firebase-admin only when actually executing against a DB
  let admin;
  try {
    admin = (await import('firebase-admin')).default;
  } catch (err) {
    console.error(
      '[migrate] firebase-admin is not installed in this environment. Install inside functions/ or CI before live runs.',
    );
    process.exit(1);
  }

  if (!admin.apps.length) {
    admin.initializeApp({
      projectId: project,
    });
  }
  const db = admin.firestore();
  const trackerRef = db.collection('_system_migrations');

  for (const file of files) {
    const version = path.basename(file, '.mjs');
    const docRef = trackerRef.doc(version);
    const snap = await docRef.get();
    if (snap.exists && snap.data()?.status === 'applied') {
      console.log(`[migrate] ${project}: ${version} already applied — skipping.`);
      continue;
    }

    console.log(`[migrate] ${project}: applying ${version} to library=${library}...`);
    const startedAt = new Date().toISOString();
    try {
      const mod = await import(pathToFileURL(path.join(migrationsDir, file)).href);
      if (typeof mod.up !== 'function') {
        throw new Error(`Migration ${file} does not export async function up(ctx)`);
      }
      await mod.up({ db, admin, projectId: project, libraryId: library });
      await docRef.set(
        {
          version,
          file,
          projectId: project,
          libraryId: library,
          status: 'applied',
          startedAt,
          completedAt: new Date().toISOString(),
        },
        { merge: true },
      );
      console.log(`[migrate] ${project}: ${version} applied ✓`);
    } catch (err) {
      await docRef.set(
        {
          version,
          file,
          projectId: project,
          libraryId: library,
          status: 'failed',
          errorMessage: String(err?.message || err),
          startedAt,
          failedAt: new Date().toISOString(),
        },
        { merge: true },
      );
      console.error(`[migrate] ${project}: ${version} FAILED ->`, err);
      process.exit(1);
    }
  }
}

main().catch((err) => {
  console.error('[migrate] Fatal error:', err);
  process.exit(1);
});
