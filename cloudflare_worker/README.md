# StudyHub Free Closed-App FCM Push Worker (No Firebase Blaze Needed!)

Uses **Cloudflare Workers Free Tier (100,000 req/day, no credit card)** + **FCM HTTP v1 API (free)**.

## 3-Step Setup (5 Minutes)

### Step 1: Get Firebase Service Account JSON
1. Open Firebase Console → Project Settings → **Service accounts**
2. Click **Generate new private key** (downloads a `.json` file — NEVER commit it to Git!)

### Step 2: Deploy Free Cloudflare Worker
```powershell
cd study_library\cloudflare_worker
npx wrangler login
npx wrangler secret put FIREBASE_SERVICE_ACCOUNT_JSON   # Paste the full JSON file content
npx wrangler deploy
```
Copy the live URL printed by Wrangler, e.g.:
`https://studyhub-fcm-push.<your-subdomain>.workers.dev`

*(Optional security: run `npx wrangler secret put PUSH_SHARED_SECRET` to protect the endpoint.)*

### Step 3: Save the Worker URL in Your Library
In Firestore under:
`libraries/{libraryId}/settings/communications`
add:
```json
{
  "fcmPushWorkerUrl": "https://studyhub-fcm-push.<your-subdomain>.workers.dev"
}
```
*(Or pass `--dart-define=FCM_PUSH_WORKER_URL=...` at build time.)*

Once saved, `AppNotificationService.sendNotification(...)` automatically dispatches instant closed-app pushes for:
- New registrations
- Payments & receipts
- Seat requests
- Feedback
- Announcements
