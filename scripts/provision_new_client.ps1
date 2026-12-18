<#
.SYNOPSIS
  Ready-to-Sell New Client / Demo Firebase Project Provisioning Script.
.DESCRIPTION
  Deploys Firestore rules, Firestore indexes, optional Storage rules, a clean
  plain Flutter Web build, and clean neutral public HTML portals (zero Client #1
  Cozy Corner branding, logos, or fallback IDs) to a separate Firebase project.
  Never modifies study_library/public/ (Cozy Corner Client #1 stays untouched).
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectId,
    [string]$OrgName = "Study Library",
    [string]$LibraryId = "default_library",
    [Parameter(Mandatory = $true)]
    [string]$ApiKey,
    [Parameter(Mandatory = $true)]
    [string]$AppId,
    [Parameter(Mandatory = $true)]
    [string]$SenderId,
    [switch]$DemoMode,
    [switch]$SkipStorage
)

$ErrorActionPreference = "Stop"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  StudyHub — Provisioning Separate Project: $ProjectId" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

$stagePublic = "build\client_public"
if (Test-Path $stagePublic) { Remove-Item $stagePublic -Recurse -Force }
New-Item -ItemType Directory -Path $stagePublic -Force | Out-Null

# Copy base static assets into isolated staging directory (never mutates public/)
Copy-Item -Path "public\*" -Destination $stagePublic -Recurse -Force
if (Test-Path "$stagePublic\app") { Remove-Item "$stagePublic\app" -Recurse -Force }
New-Item -ItemType Directory -Path "$stagePublic\app" -Force | Out-Null

# Prepare temporary firebase.deploy.json pointing hosting.public to build/client_public
$baseCfg = Get-Content "firebase.json" -Raw -Encoding UTF8 | ConvertFrom-Json
if ($baseCfg.hosting -is [System.Array]) { $baseCfg.hosting = $baseCfg.hosting[0] }
$baseCfg.hosting.site = $ProjectId
$baseCfg.hosting.public = $stagePublic
$tempCfgPath = "firebase.deploy.tmp.json"
$baseCfg | ConvertTo-Json -Depth 20 | Set-Content $tempCfgPath -Encoding UTF8

try {
    # 1. Deploy Firestore rules & indexes (and optional Storage rules)
    $onlyTargets = if ($SkipStorage) { "firestore:rules,firestore:indexes" } else { "firestore:rules,firestore:indexes,storage" }
    Write-Host "`n[1/4] Deploying $onlyTargets to $ProjectId..." -ForegroundColor Yellow
    $rulesOk = $false
    for ($attempt = 1; $attempt -le 3; $attempt++) {
        firebase deploy --config $tempCfgPath --only $onlyTargets --project $ProjectId
        if ($LASTEXITCODE -eq 0) { $rulesOk = $true; break }
        Write-Host "Retrying $onlyTargets deploy (attempt $($attempt + 1)/3)..." -ForegroundColor Yellow
        Start-Sleep -Seconds 5
    }
    if (-not $rulesOk) {
        throw "Failed to deploy rules/indexes to $ProjectId."
    }

    # 2. Build clean, plain white-label Flutter Web bundle
    Write-Host "`n[2/4] Compiling clean Flutter Web bundle for https://$ProjectId.web.app..." -ForegroundColor Yellow
    $demoFlag = if ($DemoMode) { "true" } else { "false" }
    flutter build web --release --no-wasm-dry-run --base-href /app/ `
        --dart-define=APP_NAME="$OrgName" `
        --dart-define=DEFAULT_LIBRARY_ID="$LibraryId" `
        --dart-define=WEB_BASE_URL="https://$ProjectId.web.app" `
        --dart-define=CLEAN_WHITE_LABEL=true `
        --dart-define=IS_DEMO_MODE=$demoFlag `
        --dart-define=FB_API_KEY="$ApiKey" `
        --dart-define=FB_APP_ID="$AppId" `
        --dart-define=FB_SENDER_ID="$SenderId" `
        --dart-define=FB_PROJECT_ID="$ProjectId" `
        --dart-define=FB_AUTH_DOMAIN="$ProjectId.firebaseapp.com" `
        --dart-define=FB_STORAGE_BUCKET="$ProjectId.firebasestorage.app"
    if ($LASTEXITCODE -ne 0) {
        throw "Flutter Web build failed."
    }

    Copy-Item -Path "build\web\*" -Destination "$stagePublic\app\" -Recurse -Force

    # Remove Client #1 static favicon/icons in staged app/ so Cozy Corner logo never flashes
    foreach ($iconRel in @("app\favicon.png", "app\favicon.ico", "app\icons\Icon-192.png", "app\icons\Icon-512.png", "app\icons\Icon-maskable-192.png", "app\icons\Icon-maskable-512.png")) {
        $p = Join-Path $stagePublic $iconRel
        if (Test-Path $p) { Remove-Item $p -Force }
    }

    # 3. Scrub ALL Client #1 (Cozy Corner) info, logos, and Firebase IDs from staged HTML & update.json
    Write-Host "`n[3/4] Scrubbing Client #1 branding and wiring $ProjectId into staged portals..." -ForegroundColor Yellow
    $htmlFiles = Get-ChildItem -Path $stagePublic -Filter "*.html" -Recurse
    foreach ($f in $htmlFiles) {
        $c = Get-Content $f.FullName -Raw -Encoding UTF8

        # Replace Firebase Web Config with target project's config
        $c = $c -replace 'AIzaSyClC8NiUxzJAH8vID1SnSChJv40H_rRCts', $ApiKey
        $c = $c -replace 'study-lib-mgmt-2026\.firebaseapp\.com', "$ProjectId.firebaseapp.com"
        $c = $c -replace 'study-lib-mgmt-2026\.firebasestorage\.app', "$ProjectId.firebasestorage.app"
        $c = $c -replace 'study-lib-mgmt-2026\.web\.app', "$ProjectId.web.app"
        $c = $c -replace 'study-lib-mgmt-2026', $ProjectId
        $c = $c -replace '670017745754', $SenderId
        $c = $c -replace '1:670017745754:web:65b2714afda4abe9d03963', $AppId

        # Replace fallback library/section IDs and contact details
        $c = $c -replace 'aPSMq8xSAjuZQh2fTtuY', $LibraryId
        $c = $c -replace 'The Cozy Corner Study Centre', $OrgName
        $c = $c -replace 'Cozy Corner Study Centre', $OrgName
        $c = $c -replace 'The Cozy Corner', $OrgName
        $c = $c -replace 'Cozy Corner', $OrgName
        $c = $c -replace 'Cozy Hall', 'Main Hall'
        $c = $c -replace 'Front Of Reliance Fashion Factory, Nath Road, Parli-431515', ''
        $c = $c -replace '\+91 94032 43830', ''
        $c = $c -replace '9403243830', ''
        $c = $c -replace '8625982248', ''
        $c = $c -replace 'thecozycornersc@gmail\.com', ''
        $c = $c -replace 'Where focus meets comfort', 'Smart Study Centre'

        # Replace Cozy Corner loader img & favicon with clean neutral StudyHub emblem (handle '>' inside onerror attribute)
        $c = $c -replace '<img\s+id="loader-logo-img"[\s\S]*?</span>'';">', '<span style="color:#FFF8F0;font-weight:800;font-size:28px;line-height:1;">📚</span>'
        $c = $c -replace '<img[^>]*src="/app/favicon\.png"[^>]*>', '<span style="color:#FFF8F0;font-weight:800;font-size:28px;line-height:1;">📚</span>'
        $c = $c -replace '<link rel="icon" type="image/png" id="appFavicon" href="/app/favicon\.png"\s*/?>', '<link rel="icon" type="image/png" id="appFavicon" />'
        $c = $c -replace 'if \(data\.organization\)', 'if (false && data.organization)'

        # In seats/index.html: never synthesize fake 60-seat fallback layout for clean new clients
        if ($f.FullName -match 'seats\\index\.html$') {
            $c = $c -replace 'const DEFAULT_TOTAL_SEATS = 60;', 'const DEFAULT_TOTAL_SEATS = 0;'
            $c = $c -replace 'function generateDefaultSeats\(\) \{[\s\S]*?return seats;\s*\}', 'function generateDefaultSeats() { return []; }'
            $c = $c -replace 'grid\.style\.gridTemplateColumns = `repeat\(\$\{safeCols\}, 52px\)`;', 'if (seats.length === 0) { grid.style.gridTemplateColumns = "1fr"; grid.innerHTML = "<div style=\"padding:32px;text-align:center;color:#94A3B8;font-size:14px;\">No desks configured yet. Add a section &amp; desks in Admin &rarr; Seats to display your live seat map.</div>"; ["statTotal","statAvailable","statOccupied","statReserved","statMaint"].forEach(function(id){ var el=document.getElementById(id); if(el) el.innerText="0"; }); return; } grid.style.gridTemplateColumns = `repeat(${safeCols}, 52px)`;'
        }

        Set-Content -Path $f.FullName -Value $c -Encoding UTF8
    }

    # Strip Client #1 organization block from staged update.json
    $updPath = "$stagePublic\update.json"
    if (Test-Path $updPath) {
        $u = Get-Content $updPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($u.PSObject.Properties['organization']) {
            $u.PSObject.Properties.Remove('organization')
        }
        $u | ConvertTo-Json -Depth 12 | Set-Content $updPath -Encoding UTF8
    }

    # 4. Deploy Hosting to the new client project (with retry)
    Write-Host "`n[4/4] Deploying Hosting to https://$ProjectId.web.app..." -ForegroundColor Yellow
    $hostOk = $false
    for ($attempt = 1; $attempt -le 3; $attempt++) {
        firebase deploy --config $tempCfgPath --only hosting --project $ProjectId
        if ($LASTEXITCODE -eq 0) { $hostOk = $true; break }
        Write-Host "Retrying hosting deploy (attempt $($attempt + 1)/3)..." -ForegroundColor Yellow
        Start-Sleep -Seconds 5
    }
    if (-not $hostOk) {
        throw "Hosting deploy failed for $ProjectId."
    }

    Write-Host "`n==========================================================" -ForegroundColor Green
    Write-Host "  PROJECT LIVE (100% CLEAN): https://$ProjectId.web.app/app/" -ForegroundColor Green
    Write-Host "==========================================================" -ForegroundColor Green
} finally {
    if (Test-Path $tempCfgPath) { Remove-Item $tempCfgPath -Force -ErrorAction SilentlyContinue }
}
