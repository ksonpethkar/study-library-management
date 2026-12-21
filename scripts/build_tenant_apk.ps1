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

$gsTarget = "android\app\google-services.json"
$logoTarget = "assets\images\app_logo.png"
$logoTransTarget = "assets\images\app_logo_transparent.png"
$resDir = "android\app\src\main\res"
$neutralLogo = "assets\neutral_defaults\app_logo.png"
$neutralLogoTrans = "assets\neutral_defaults\app_logo_transparent.png"
$neutralIcons = @{
  "mipmap-mdpi\ic_launcher.png"    = "assets\neutral_defaults\favicon.png"
  "mipmap-hdpi\ic_launcher.png"    = "assets\neutral_defaults\Icon-192.png"
  "mipmap-xhdpi\ic_launcher.png"   = "assets\neutral_defaults\Icon-192.png"
  "mipmap-xxhdpi\ic_launcher.png"  = "assets\neutral_defaults\Icon-192.png"
  "mipmap-xxxhdpi\ic_launcher.png" = "assets\neutral_defaults\Icon-192.png"
  "drawable-mdpi\ic_launcher_foreground.png"    = "assets\neutral_defaults\Icon-maskable-192.png"
  "drawable-hdpi\ic_launcher_foreground.png"    = "assets\neutral_defaults\Icon-maskable-192.png"
  "drawable-xhdpi\ic_launcher_foreground.png"   = "assets\neutral_defaults\Icon-maskable-192.png"
  "drawable-xxhdpi\ic_launcher_foreground.png"  = "assets\neutral_defaults\Icon-maskable-512.png"
  "drawable-xxxhdpi\ic_launcher_foreground.png" = "assets\neutral_defaults\Icon-maskable-512.png"
}

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host "  Building Isolated APK: $AppName ($ApplicationId)" -ForegroundColor Cyan
Write-Host "  Project: $ProjectId | Library: $LibraryId | Demo: $DemoMode" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# Backup Client #1 files
Copy-Item $gsTarget "$backupDir\google-services.json" -Force
Copy-Item $logoTarget "$backupDir\app_logo.png" -Force
Copy-Item $logoTransTarget "$backupDir\app_logo_transparent.png" -Force
foreach ($rel in $neutralIcons.Keys) {
  $full = Join-Path $resDir $rel
  if (Test-Path $full) {
    $bk = Join-Path $backupDir $rel
    New-Item -ItemType Directory -Path (Split-Path -Parent $bk) -Force | Out-Null
    Copy-Item $full $bk -Force
  }
}

try {
  # Swap in tenant firebase config & neutral icons
  Copy-Item $GoogleServicesPath $gsTarget -Force
  Copy-Item $neutralLogo $logoTarget -Force
  Copy-Item $neutralLogoTrans $logoTransTarget -Force
  foreach ($rel in $neutralIcons.Keys) {
    $full = Join-Path $resDir $rel
    if (Test-Path $full) {
      Copy-Item $neutralIcons[$rel] $full -Force
    }
  }

  $isDemoStr = if ($DemoMode) { "true" } else { "false" }
  $webBase = "https://$ProjectId.web.app"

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

  $outPath = Join-Path $root "build\$OutputApkName"
  Copy-Item "build\app\outputs\flutter-apk\app-release.apk" $outPath -Force
  $sizeMb = [math]::Round((Get-Item $outPath).Length / 1MB, 1).ToString("0.0")
  Write-Host "`n[PASS] Built isolated APK: $outPath ($sizeMb MB)" -ForegroundColor Green
} finally {
  # Always restore Client #1 files intact
  Copy-Item "$backupDir\google-services.json" $gsTarget -Force
  Copy-Item "$backupDir\app_logo.png" $logoTarget -Force
  Copy-Item "$backupDir\app_logo_transparent.png" $logoTransTarget -Force
  foreach ($rel in $neutralIcons.Keys) {
    $bk = Join-Path $backupDir $rel
    $full = Join-Path $resDir $rel
    if (Test-Path $bk) {
      Copy-Item $bk $full -Force
    }
  }
  Remove-Item $backupDir -Recurse -Force -ErrorAction SilentlyContinue
  Write-Host "[OK] Restored Client #1 files cleanly." -ForegroundColor DarkGray
}
