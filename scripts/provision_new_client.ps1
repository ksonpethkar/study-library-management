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
    [switch]$SkipStorage,
    [string]$ApkAssetName = "",
    [string]$ApkSizeLabel = "56.2 MB",
    [string]$RecaptchaV3Key = ""
)

$ErrorActionPreference = "Stop"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  StudyHub — Provisioning Separate Project: $ProjectId" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

$stagePublic = "build\client_public_$ProjectId"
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
$tempCfgPath = Join-Path (Get-Location).Path "firebase.deploy.$ProjectId.tmp.json"
[System.IO.File]::WriteAllText($tempCfgPath, ($baseCfg | ConvertTo-Json -Depth 20), (New-Object System.Text.UTF8Encoding($false)))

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
    $effectiveRecaptchaKey = if ($RecaptchaV3Key) { $RecaptchaV3Key } else { $env:RECAPTCHA_V3_KEY }
    $buildArgs = @(
        "build", "web", "--release", "--no-wasm-dry-run", "--base-href", "/app/",
        "--dart-define=APP_NAME=$OrgName",
        "--dart-define=DEFAULT_LIBRARY_ID=$LibraryId",
        "--dart-define=WEB_BASE_URL=https://$ProjectId.web.app",
        "--dart-define=CLEAN_WHITE_LABEL=true",
        "--dart-define=IS_DEMO_MODE=$demoFlag",
        "--dart-define=FB_API_KEY=$ApiKey",
        "--dart-define=FB_APP_ID=$AppId",
        "--dart-define=FB_SENDER_ID=$SenderId",
        "--dart-define=FB_PROJECT_ID=$ProjectId",
        "--dart-define=FB_AUTH_DOMAIN=$ProjectId.firebaseapp.com",
        "--dart-define=FB_STORAGE_BUCKET=$ProjectId.firebasestorage.app"
    )
    if ($effectiveRecaptchaKey) {
        Write-Host "  [App Check] Enabling Web ReCaptchaV3 via RECAPTCHA_V3_KEY" -ForegroundColor Green
        $buildArgs += "--dart-define=RECAPTCHA_V3_KEY=$effectiveRecaptchaKey"
    } else {
        Write-Host "  [App Check Notice] RECAPTCHA_V3_KEY not provided; Web App Check will stay inactive." -ForegroundColor DarkYellow
    }
    & flutter @buildArgs
    if ($LASTEXITCODE -ne 0) {
        throw "Flutter Web build failed."
    }

    Copy-Item -Path "build\web\*" -Destination "$stagePublic\app\" -Recurse -Force

    # Replace ALL static favicons, PWA icons, and bundled Flutter app_logo images with the
    # clean neutral StudyHub default pack so Client #1's logo is NEVER shipped to other tenants.
    $neutralDir = "assets\neutral_defaults"
    if (-not (Test-Path $neutralDir)) {
        throw "ISOLATION GATE ABORT: Missing $neutralDir neutral icon pack."
    }
    $iconCopyMap = @{
        "favicon.png"              = @("favicon.png", "app\favicon.png")
        "favicon.ico"              = @("favicon.ico", "app\favicon.ico")
        "Icon-32.png"              = @("icons\Icon-32.png", "app\icons\Icon-32.png")
        "Icon-64.png"              = @("icons\Icon-64.png", "app\icons\Icon-64.png")
        "Icon-192.png"             = @("icons\Icon-192.png", "app\icons\Icon-192.png")
        "Icon-512.png"             = @("icons\Icon-512.png", "app\icons\Icon-512.png")
        "Icon-maskable-192.png"    = @("icons\Icon-maskable-192.png", "app\icons\Icon-maskable-192.png")
        "Icon-maskable-512.png"    = @("icons\Icon-maskable-512.png", "app\icons\Icon-maskable-512.png")
        "app_logo.png"              = @("app\assets\assets\images\app_logo.png", "app\assets\assets\images\app_logo_chocolate.png")
        "app_logo_transparent.png"  = @("app\assets\assets\images\app_logo_transparent.png")
        "app_logo_transparent.webp" = @("app\assets\assets\images\app_logo_transparent.webp")
    }
    foreach ($srcName in $iconCopyMap.Keys) {
        $srcPath = Join-Path $neutralDir $srcName
        if (-not (Test-Path $srcPath)) { continue }
        foreach ($destRel in $iconCopyMap[$srcName]) {
            $destPath = Join-Path $stagePublic $destRel
            $destParent = Split-Path -Parent $destPath
            if (-not (Test-Path $destParent)) { New-Item -ItemType Directory -Path $destParent -Force | Out-Null }
            Copy-Item -Path $srcPath -Destination $destPath -Force
        }
    }

    # Delete any Client #1 branded images from staged public/images so they can never be served
    $stagedImagesDir = Join-Path $stagePublic "images"
    if (Test-Path $stagedImagesDir) {
        Get-ChildItem -Path $stagedImagesDir -Filter "*cozy*" -File -Recurse | Remove-Item -Force -ErrorAction SilentlyContinue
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
        $c = $c -replace '<div class="brand-motto">[^<]*</div>', ''
        $c = $c -replace 'स्वाध्यायेन ज्ञानवृद्धिः', ''
        $c = $c -replace '6:00 AM – 11:00 PM', ''
        $c = $c -replace '/images/cozy_corner_logo\.jpg', '/app/favicon.png'
        # Strip hardcoded Client #1 orgMeta block (address/phone/email/hours) until live Firestore loads tenant data
        $c = $c -replace '<div class="org-meta" id="orgMeta">[\s\S]*?</div>\s*</div>', '<div class="org-meta" id="orgMeta" style="display:none;"><span class="org-address" id="orgAddress"></span><div class="org-links" id="orgLinks"></div></div>'

        # Replace Cozy Corner loader img tags & multi-line appLogo container with the neutral StudyHub emblem
        $c = $c -replace '<img\s+id="loader-logo-img"[\s\S]*?</span>'';">', '<img id="loader-logo-img" src="/app/favicon.png" alt="Logo" style="width:52px;height:52px;border-radius:12px;object-fit:contain;" />'
        $c = $c -replace '<div class="app-icon" id="appLogo">[\s\S]*?</div>', '<div class="app-icon" id="appLogo" style="background:transparent;box-shadow:none;"><img src="/app/favicon.png" alt="Logo" style="width:72px;height:72px;border-radius:18px;object-fit:contain;" /></div>'
        # Cache-bust favicon links so browsers immediately drop any stale cached tab icon
        $c = $c -replace 'href="/app/favicon\.ico"', "href=`"/app/favicon.ico?v=$ProjectId`""
        $c = $c -replace 'href="/app/favicon\.png"', "href=`"/app/favicon.png?v=$ProjectId`""
        $c = $c -replace 'href="/app/icons/Icon-192\.png"', "href=`"/app/icons/Icon-192.png?v=$ProjectId`""
        $c = $c -replace "background: linear-gradient\(135deg, #78350F 0%, #D97706 100%\);", "background: transparent;"
        $c = $c -replace "background: linear-gradient\(135deg, #B45309 0%, #D97706 100%\);", "background: linear-gradient(135deg, #0F766E 0%, #14B8A6 100%);"
        $c = $c -replace "background: linear-gradient\(135deg, #92400E 0%, #B45309 100%\);", "background: linear-gradient(135deg, #115E59 0%, #0F766E 100%);"
        $c = $c -replace "background: linear-gradient\(135deg, #4F46E5 0%, #7C3AED 100%\);", "background: linear-gradient(135deg, #1E293B 0%, #334155 100%);"
        $c = $c -replace "'Download Android APK \(' \+ size \+ ' · Fast\)'", "'Download Android APK (' + size + ')'"
        $c = $c -replace "webBadge\.style\.display = 'inline-flex';", "webBadge.style.display = 'none';"
        $c = $c -replace 'if \(data\.organization\)', 'if (false && data.organization)'

        # In seats/index.html: never synthesize fake 60-seat fallback layout for clean new clients
        if ($f.FullName -match 'seats\\index\.html$') {
            $c = $c -replace 'const DEFAULT_TOTAL_SEATS = 60;', 'const DEFAULT_TOTAL_SEATS = 0;'
            $c = $c -replace 'function generateDefaultSeats\(\) \{[\s\S]*?return seats;\s*\}', 'function generateDefaultSeats() { return []; }'
            $c = $c -replace 'grid\.style\.gridTemplateColumns = `repeat\(\$\{safeCols\}, 52px\)`;', 'if (seats.length === 0) { grid.style.gridTemplateColumns = "1fr"; grid.innerHTML = "<div style=\"padding:32px;text-align:center;color:#94A3B8;font-size:14px;\">No desks configured yet. Add a section &amp; desks in Admin &rarr; Seats to display your live seat map.</div>"; ["statTotal","statAvailable","statOccupied","statReserved","statMaint"].forEach(function(id){ var el=document.getElementById(id); if(el) el.innerText="0"; }); return; } grid.style.gridTemplateColumns = `repeat(${safeCols}, 52px)`;'
        }

        [System.IO.File]::WriteAllText((Resolve-Path $f.FullName).Path, $c, (New-Object System.Text.UTF8Encoding($false)))
    }

    # Scrub & brand BOTH manifest.json and app\manifest.json so PWA install banner never leaks Client #1 or Demo branding
    foreach ($mfRel in @("manifest.json", "app\manifest.json")) {
        $mfPath = Join-Path $stagePublic $mfRel
        if (Test-Path $mfPath) {
            $mf = Get-Content $mfPath -Raw -Encoding UTF8 | ConvertFrom-Json
            $mf.name = $OrgName
            $mf.short_name = if ($OrgName.Length -gt 24) { $OrgName.Substring(0, 24).Trim() } else { $OrgName }
            $mf.description = "$OrgName - Smart Study Library Management Platform"
            $mf.background_color = "#F8FAFC"
            $mf.theme_color = "#8F4C36"
            [System.IO.File]::WriteAllText((Resolve-Path $mfPath).Path, ($mf | ConvertTo-Json -Depth 10), (New-Object System.Text.UTF8Encoding($false)))
        }
    }

    # Strip Client #1 organization block & wire tenant-specific isolated APK URL into staged update.json
    $updPath = "$stagePublic\update.json"
    if (Test-Path $updPath) {
        $u = Get-Content $updPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($u.PSObject.Properties['organization']) {
            $u.PSObject.Properties.Remove('organization')
        }
        if ($ApkAssetName) {
            $tagVer = if ($u.android.versionName) { ($u.android.versionName -split '\+')[0] } else { $u.latestVersion }
            $tenantApkUrl = "https://github.com/ksonpethkar/study-library-management/releases/download/v$tagVer/$ApkAssetName"
            $u.downloadUrl = $tenantApkUrl
            $u.arm64DownloadUrl = $tenantApkUrl
            $u.apkSize = $ApkSizeLabel
            $u.arm64ApkSize = $ApkSizeLabel
            if ($u.android) {
                $u.android.downloadUrl = $tenantApkUrl
                $u.android.apkUrl = $tenantApkUrl
                $u.android.arm64DownloadUrl = $tenantApkUrl
                $u.android.apkSize = $ApkSizeLabel
                $u.android.arm64ApkSize = $ApkSizeLabel
            }
        }
        $absUpdPath = (Resolve-Path $updPath).Path
        $updJsonText = ($u | ConvertTo-Json -Depth 12)
        # Scrub any Client #1 brand mentions from shared changelog notes on non-Client-1 tenants
        $updJsonText = $updJsonText -replace '(?i)The Cozy Corner Study Centre', 'Primary Client'
        $updJsonText = $updJsonText -replace '(?i)Cozy Corner', 'Primary Client'
        $updJsonText = $updJsonText -replace '(?i)thecozycornersc@gmail\.com', ''
        $updJsonText = $updJsonText -replace '(?i)cozycorner', 'library'
        [System.IO.File]::WriteAllText($absUpdPath, $updJsonText, (New-Object System.Text.UTF8Encoding($false)))
    }

    # 3.5 Pre-Deploy Isolation Safety Gate (HARD ABORT on any cross-tenant mismatch OR logo leak)
    if (-not (Test-Path $tempCfgPath)) {
        [System.IO.File]::WriteAllText($tempCfgPath, ($baseCfg | ConvertTo-Json -Depth 20), (New-Object System.Text.UTF8Encoding($false)))
    }
    $verifyCfg = Get-Content $tempCfgPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($verifyCfg.hosting.site -ne $ProjectId) {
        throw "ISOLATION GATE ABORT: hosting.site ($($verifyCfg.hosting.site)) != target ProjectId ($ProjectId)."
    }

    # SHA-256 binary guard: never ship Client #1's logo or favicon inside another tenant
    $forbiddenHashes = @{}
    foreach ($c1Img in @("assets\images\app_logo.png", "assets\images\app_logo_transparent.png", "assets\images\app_logo_transparent.webp", "web\favicon.png")) {
        if (Test-Path $c1Img) {
            $h = (Get-FileHash -Path $c1Img -Algorithm SHA256).Hash
            $forbiddenHashes[$h] = $c1Img
        }
    }
    if ($ProjectId -ne "study-lib-mgmt-2026") {
        foreach ($leakedImg in @("images\cozy_corner_logo.jpg")) {
            $lp = Join-Path $stagePublic $leakedImg
            if (Test-Path $lp) {
                throw "ISOLATION GATE ABORT: Client #1 image '$leakedImg' leaked into staged portal!"
            }
        }
        $stagedRootHtml = Join-Path $stagePublic "index.html"
        if (Test-Path $stagedRootHtml) {
            $rootHtmlText = [System.IO.File]::ReadAllText((Resolve-Path $stagedRootHtml).Path)
            if ($rootHtmlText.Contains("cozy_corner_logo") -or $rootHtmlText.Contains("स्वाध्यायेन")) {
                throw "ISOLATION GATE ABORT: Staged index.html still contains Client #1 logo or motto!"
            }
        }
        foreach ($stagedRel in @("favicon.png", "app\favicon.png", "app\icons\Icon-192.png", "app\assets\assets\images\app_logo_transparent.webp")) {
            $sp = Join-Path $stagePublic $stagedRel
            if (-not (Test-Path $sp)) {
                throw "ISOLATION GATE ABORT: Missing required neutral image '$stagedRel'!"
            }
            $sh = (Get-FileHash -Path $sp -Algorithm SHA256).Hash
            if ($forbiddenHashes.ContainsKey($sh)) {
                throw "ISOLATION GATE ABORT: Staged '$stagedRel' matches Client #1 image '$($forbiddenHashes[$sh])' (SHA-256 leak)!"
            }
        }
    }
    $mainJsPath = "$stagePublic\app\main.dart.js"
    if (Test-Path $mainJsPath) {
        $mainJs = [System.IO.File]::ReadAllText((Resolve-Path $mainJsPath).Path)
        if (-not $mainJs.Contains($ProjectId)) {
            throw "ISOLATION GATE ABORT: Staged main.dart.js does not contain target ProjectId '$ProjectId'."
        }
        if ($ProjectId -ne "study-lib-mgmt-2026" -and $mainJs.Contains("study-lib-mgmt-2026")) {
            throw "ISOLATION GATE ABORT: Staged main.dart.js leaks primary project ID 'study-lib-mgmt-2026'!"
        }
        if (-not $DemoMode -and $mainJs.Contains("Interactive Full-Feature SaaS Demo")) {
            throw "ISOLATION GATE ABORT: Non-demo build contains Demo Mode marker!"
        }
    }
    Write-Host "  [Isolation Gate PASSED] site=$ProjectId, DemoMode=$DemoMode" -ForegroundColor Green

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
