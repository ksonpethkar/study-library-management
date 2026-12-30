<#
.SYNOPSIS
  Builds a 100% isolated per-tenant Android arm64-v8a release APK without mutating Client #1.
.DESCRIPTION
  Temporarily backs up Client #1's google-services.json, bundled app_logo*.png, and
  Android mipmap-* launcher icons, swaps in the target tenant's Firebase config and
  neutral default icons, builds the signed arm64-v8a APK with tenant-specific
  applicationId, android:label, and --dart-define flags, and restores EVERY Client #1
  file inside finally{}.
#>
param(
  [Parameter(Mandatory = $true)][string]$ProjectId,
  [Parameter(Mandatory = $true)][string]$ApplicationId,
  [Parameter(Mandatory = $true)][string]$AppName,
  [Parameter(Mandatory = $true)][string]$LibraryId,
  [Parameter(Mandatory = $true)][string]$GoogleServicesPath,
  [Parameter(Mandatory = $true)][string]$OutputApkName,
  [string]$ShorebirdAppId = "",
  [switch]$DemoMode
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

if (-not (Test-Path $GoogleServicesPath)) {
  throw "Missing GoogleServicesPath: $GoogleServicesPath"
}

$gs = Get-Content $GoogleServicesPath -Raw -Encoding UTF8 | ConvertFrom-Json
$fbProjectId = $gs.project_info.project_id
$fbSenderId = $gs.project_info.project_number
$fbBucket = $gs.project_info.storage_bucket
$fbAndroidAppId = $gs.client[0].client_info.mobilesdk_app_id
$fbAndroidApiKey = $gs.client[0].api_key[0].current_key

if ($fbProjectId -ne $ProjectId) {
  throw "ISOLATION GATE ABORT: google-services.json project_id ($fbProjectId) != target ($ProjectId)"
}

$backupDir = Join-Path $root "build\c1_backup_tmp"
if (Test-Path $backupDir) { Remove-Item $backupDir -Recurse -Force }
New-Item -ItemType Directory -Path $backupDir -Force | Out-Null

$gsTarget = Join-Path $root "android\app\google-services.json"
$shorebirdTarget = Join-Path $root "shorebird.yaml"
$logoTarget = Join-Path $root "assets\images\app_logo.png"
$logoTransTarget = Join-Path $root "assets\images\app_logo_transparent.png"
$resDir = Join-Path $root "android\app\src\main\res"
$colorsTarget = Join-Path $root "android\app\src\main\res\values\colors.xml"
$neutralLogo = Join-Path $root "assets\neutral_defaults\app_logo.png"
$neutralLogoTrans = Join-Path $root "assets\neutral_defaults\app_logo_transparent.png"
$iconRels = @(
  "mipmap-mdpi\ic_launcher.png",
  "mipmap-hdpi\ic_launcher.png",
  "mipmap-xhdpi\ic_launcher.png",
  "mipmap-xxhdpi\ic_launcher.png",
  "mipmap-xxxhdpi\ic_launcher.png",
  "drawable-mdpi\ic_launcher_foreground.png",
  "drawable-hdpi\ic_launcher_foreground.png",
  "drawable-xhdpi\ic_launcher_foreground.png",
  "drawable-xxhdpi\ic_launcher_foreground.png",
  "drawable-xxxhdpi\ic_launcher_foreground.png"
)

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host "  Building Isolated APK: $AppName ($ApplicationId)" -ForegroundColor Cyan
Write-Host "  Project: $ProjectId | Library: $LibraryId | Demo: $DemoMode" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# Backup Client #1 files
Copy-Item $gsTarget "$backupDir\google-services.json" -Force
if (Test-Path $shorebirdTarget) {
  Copy-Item $shorebirdTarget "$backupDir\shorebird.yaml" -Force
}
Copy-Item $logoTarget "$backupDir\app_logo.png" -Force
Copy-Item $logoTransTarget "$backupDir\app_logo_transparent.png" -Force
if (Test-Path $colorsTarget) {
  Copy-Item $colorsTarget "$backupDir\colors.xml" -Force
}
foreach ($rel in $iconRels) {
  $full = Join-Path $resDir $rel
  if (Test-Path $full) {
    $bk = Join-Path $backupDir $rel
    New-Item -ItemType Directory -Path (Split-Path -Parent $bk) -Force | Out-Null
    Copy-Item $full $bk -Force
  }
}

$tmpLogoFile = $null
try {
  # Swap in tenant firebase config & clear build/app so Gradle never serves stale google-services.json or partial intermediates
  Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
  Start-Sleep -Milliseconds 500
  Remove-Item (Join-Path $root "build\app") -Recurse -Force -ErrorAction SilentlyContinue
  Copy-Item $GoogleServicesPath $gsTarget -Force
  (Get-Item $gsTarget).LastWriteTime = Get-Date
  $gsVerify = Get-Content $gsTarget -Raw -Encoding UTF8 | ConvertFrom-Json
  $swappedPid = $gsVerify.project_info.project_id
  $swappedPkg = $gsVerify.client[0].client_info.android_client_info.package_name
  if ($swappedPid -ne $ProjectId -or $swappedPkg -ne $ApplicationId) {
    throw "ISOLATION GATE ABORT: swapped google-services.json ($swappedPid / $swappedPkg) != ($ProjectId / $ApplicationId)"
  }
  Write-Host "  [GS] Verified google-services.json -> $swappedPid ($swappedPkg)" -ForegroundColor Green

  # Auto-fetch tenant custom logoUrl from Firestore (except Demo, which always uses neutral branding)
  $customLogoApplied = $false
  if (-not $DemoMode) {
    try {
      $fsDocUrl = "https://firestore.googleapis.com/v1/projects/$ProjectId/databases/(default)/documents/libraries/$LibraryId"
      $fsResp = Invoke-RestMethod -Uri $fsDocUrl -Method Get -TimeoutSec 10 -ErrorAction Stop
      $logoUrl = $fsResp.fields.logoUrl.stringValue
      if (-not [string]::IsNullOrWhiteSpace($logoUrl) -and $logoUrl -match '^https?://') {
        $tmpLogoFile = Join-Path $backupDir "tenant_custom_logo.img"
        Invoke-WebRequest -Uri $logoUrl -OutFile $tmpLogoFile -UseBasicParsing -TimeoutSec 20
        & "$PSScriptRoot\generate_launcher_icons.ps1" -SourceImage $tmpLogoFile -TargetResDir $resDir
        Copy-Item $tmpLogoFile $logoTarget -Force
        Copy-Item $tmpLogoFile $logoTransTarget -Force
        $customLogoApplied = $true
        Write-Host "  [Icon] Applied tenant custom logoUrl from Firestore." -ForegroundColor Green
      }
    } catch {
      Write-Host "  [Icon] No readable custom logoUrl for $ProjectId; falling back to neutral #8F4C36/#FFDBD0." -ForegroundColor DarkGray
    }
  }

  if (-not $customLogoApplied) {
    Copy-Item $neutralLogo $logoTarget -Force
    Copy-Item $neutralLogoTrans $logoTransTarget -Force
    & "$PSScriptRoot\generate_launcher_icons.ps1" -UseNeutralDefault -TargetResDir $resDir
    Write-Host "  [Icon] Applied neutral default icon (#8F4C36 on #FFDBD0)." -ForegroundColor Green
  }

  $isDemoStr = if ($DemoMode) { "true" } else { "false" }
  $webBase = "https://$ProjectId.web.app"

  if (-not [string]::IsNullOrWhiteSpace($ShorebirdAppId) -and (Get-Command shorebird -ErrorAction SilentlyContinue)) {
    Set-Content -Path $shorebirdTarget -Value "app_id: $ShorebirdAppId`n" -Encoding UTF8
    Write-Host "  [Shorebird] Building OTA-enabled release for app_id: $ShorebirdAppId" -ForegroundColor Cyan
    & shorebird release android --artifact=apk --flutter-version=3.47.4 --target-platform=android-arm64 --no-tree-shake-icons `
      "--dart-define=APP_NAME=$AppName" `
      "--dart-define=WEB_BASE_URL=$webBase" `
      "--dart-define=DEFAULT_LIBRARY_ID=$LibraryId" `
      "--dart-define=CLEAN_WHITE_LABEL=true" `
      "--dart-define=IS_DEMO_MODE=$isDemoStr" `
      "--dart-define=FB_PROJECT_ID=$fbProjectId" `
      "--dart-define=FB_SENDER_ID=$fbSenderId" `
      "--dart-define=FB_STORAGE_BUCKET=$fbBucket" `
      "--dart-define=FB_ANDROID_API_KEY=$fbAndroidApiKey" `
      "--dart-define=FB_ANDROID_APP_ID=$fbAndroidAppId" `
      -- "--android-project-arg=APP_ID=$ApplicationId" `
      "--android-project-arg=APP_NAME=$AppName" `
      "--android-project-arg=APP_HOST=$ProjectId.web.app"
    if ($LASTEXITCODE -ne 0) {
      throw "shorebird release android failed for $ProjectId"
    }
  } else {
    flutter build apk --release --target-platform android-arm64 `
      "--android-project-arg=APP_ID=$ApplicationId" `
      "--android-project-arg=APP_NAME=$AppName" `
      "--android-project-arg=APP_HOST=$ProjectId.web.app" `
      "--dart-define=APP_NAME=$AppName" `
      "--dart-define=WEB_BASE_URL=$webBase" `
      "--dart-define=DEFAULT_LIBRARY_ID=$LibraryId" `
      "--dart-define=CLEAN_WHITE_LABEL=true" `
      "--dart-define=IS_DEMO_MODE=$isDemoStr" `
      "--dart-define=FB_PROJECT_ID=$fbProjectId" `
      "--dart-define=FB_SENDER_ID=$fbSenderId" `
      "--dart-define=FB_STORAGE_BUCKET=$fbBucket" `
      "--dart-define=FB_ANDROID_API_KEY=$fbAndroidApiKey" `
      "--dart-define=FB_ANDROID_APP_ID=$fbAndroidAppId"
    if ($LASTEXITCODE -ne 0) {
      throw "flutter build apk failed for $ProjectId"
    }
  }

  $outPath = Join-Path $root "build\$OutputApkName"
  Copy-Item "build\app\outputs\flutter-apk\app-release.apk" $outPath -Force
  $sizeMb = [math]::Round((Get-Item $outPath).Length / 1MB, 1).ToString("0.0")
  Write-Host "`n[PASS] Built isolated APK: $outPath ($sizeMb MB)" -ForegroundColor Green
} finally {
  # Always restore Client #1 files intact
  Copy-Item "$backupDir\google-services.json" $gsTarget -Force
  if (Test-Path "$backupDir\shorebird.yaml") {
    Copy-Item "$backupDir\shorebird.yaml" $shorebirdTarget -Force
  }
  Copy-Item "$backupDir\app_logo.png" $logoTarget -Force
  Copy-Item "$backupDir\app_logo_transparent.png" $logoTransTarget -Force
  if (Test-Path "$backupDir\colors.xml") {
    Copy-Item "$backupDir\colors.xml" $colorsTarget -Force
  }
  foreach ($rel in $iconRels) {
    $bk = Join-Path $backupDir $rel
    $full = Join-Path $resDir $rel
    if (Test-Path $bk) {
      Copy-Item $bk $full -Force
    }
  }
  Remove-Item $backupDir -Recurse -Force -ErrorAction SilentlyContinue
  Write-Host "[OK] Restored Client #1 files cleanly." -ForegroundColor DarkGray
}
