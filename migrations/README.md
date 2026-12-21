# Versioned Database Migrations

Every `.mjs` migration in this folder runs **separately** against each organisation's own isolated Firebase project via `scripts/migrate_tenant.mjs`.

## Rules
1. Name files sequentially: `001_description.mjs`, `002_description.mjs`, etc.
2. Export `export async function up({ db, admin, projectId, libraryId })`.
3. Keep migrations **idempotent and backward-compatible** (never delete or overwrite client data without an approved backup).
4. Always preview first with:
   ```powershell
   node scripts/migrate_tenant.mjs --project <projectId> --library <libraryId> --dry-run
   ```
5. Applied versions are tracked in `_system_migrations/{version}` inside each org's own Firestore database.
