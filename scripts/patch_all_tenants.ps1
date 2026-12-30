<#
.SYNOPSIS
  Publishes a Shorebird Android OTA patch to ALL tenants configured in scripts/tenants.json.
.DESCRIPTION
  Reads scripts/tenants.json dynamically:
    - Primary tenant (Cozy Corner) uses the default shorebird.yaml & google-services.json
    - Isolated tenants temporarily swap google-services.json + shorebird.yaml app_id
      and pass the exact tenant --dart-define and --android-project-arg values so
      patches match each tenant's Shorebird base release.
#>
param(
  [string]$ReleaseVersion = "",
  [string]$TenantsFile = "scripts\tenants.json",
  [string]$TargetProject = "",
  [string]$Track = "stable",
  [switch]$AllowNativeDiffs,
  [switch]$AllowAssetDiffs
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

if ([string]::IsNullOrWhiteSpace($ReleaseVersion)) {
  $pubspec = Get-Content "pubspec.yaml" -Raw -Encoding UTF8
  $verMatch = [regex]::Match($pubspec, 'version:\s*([\d.]+)\+(\d+)')
  if (-not $verMatch.Success) { throw "Failed to parse pubspec.yaml version" }
  $ReleaseVersion = "$($verMatch.Groups[1].Value)+$($verMatch.Groups[2].Value)"
}

$parsedTenants = Get-Content $TenantsFile -Raw -Encoding UTF8 | ConvertFrom-Json
$allTenants = if ($parsedTenants -is [System.Array]) { $parsedTenants } else { @($parsedTenants) }
if ($TargetProject) {
  $allTenants = @($allTenants | Where-Object { $_.projectId -eq $TargetProject })
}

$extraFlags = @()
if ($AllowNativeDiffs) { $extraFlags += "--allow-native-diffs" }
if ($AllowAssetDiffs) { $extraFlags += "--allow-asset-diffs" }

$gsTarget = Join-Path $root "android\app\google-services.json"
$shorebirdTarget = Join-Path $root "shorebird.yaml"
$backupDir = Join-Path $root "build\patch_backup_tmp"
if (Test-Path $backupDir) { Remove-Item $backupDir -Recurse -Force }
New-Item -ItemType Directory -Path $backupDir -Force | Out-Null

Copy-Item $gsTarget "$backupDir\google-services.json" -Force
Copy-Item $shorebirdTarget "$backupDir\shorebird.yaml" -Force

try {
  foreach ($t in $allTenants) {
    if ([string]::IsNullOrWhiteSpace($t.shorebirdAppId)) {
      Write-Host "Skipping $($t.name): no shorebirdAppId configured." -ForegroundColor DarkGray
      continue
    }

    Write-Host "`n==========================================================" -ForegroundColor Cyan
    Write-Host "  Patching $($t.name) ($($t.projectId)) | $ReleaseVersion" -ForegroundColor Cyan
    Write-Host "  Shorebird App ID: $($t.shorebirdAppId)" -ForegroundColor Cyan
    Write-Host "==========================================================" -ForegroundColor Cyan

    if ($t.mode -eq "primary") {
      Copy-Item "$backupDir\google-services.json" $gsTarget -Force
      Copy-Item "$backupDir\shorebird.yaml" $shorebirdTarget -Force
      & shorebird patch --platforms=android --release-version=$ReleaseVersion --track=$Track --no-tree-shake-icons @extraFlags
      if ($LASTEXITCODE -ne 0) { throw "shorebird patch failed for $($t.name)" }
    } else {
      if (-not (Test-Path $t.googleServicesPath)) {
        throw "Missing googleServicesPath for $($t.projectId): $($t.googleServicesPath)"
      }
      $gs = Get-Content $t.googleServicesPath -Raw -Encoding UTF8 | ConvertFrom-Json
      $fbProjectId = $gs.project_info.project_id
      $fbSenderId = $gs.project_info.project_number
      $fbBucket = $gs.project_info.storage_bucket
      $fbAndroidAppId = $gs.client[0].client_info.mobilesdk_app_id
      $fbAndroidApiKey = $gs.client[0].api_key[0].current_key
      $libId = if ($t.libraryId) { $t.libraryId } else { "default_library" }
      $appName = if ($t.orgName) { $t.orgName } else { "Study Library" }
      $isDemoStr = if ($t.demoMode -eq $true) { "true" } else { "false" }
      $webBase = "https://$($t.projectId).web.app"

      Copy-Item $t.googleServicesPath $gsTarget -Force
      Set-Content -Path $shorebirdTarget -Value "app_id: $($t.shorebirdAppId)`n" -Encoding UTF8

      & shorebird patch --platforms=android --release-version=$ReleaseVersion --track=$Track --no-tree-shake-icons @extraFlags `
        "--dart-define=APP_NAME=$appName" `
        "--dart-define=WEB_BASE_URL=$webBase" `
        "--dart-define=DEFAULT_LIBRARY_ID=$libId" `
        "--dart-define=CLEAN_WHITE_LABEL=true" `
        "--dart-define=IS_DEMO_MODE=$isDemoStr" `
        "--dart-define=FB_PROJECT_ID=$fbProjectId" `
        "--dart-define=FB_SENDER_ID=$fbSenderId" `
        "--dart-define=FB_STORAGE_BUCKET=$fbBucket" `
        "--dart-define=FB_ANDROID_API_KEY=$fbAndroidApiKey" `
        "--dart-define=FB_ANDROID_APP_ID=$fbAndroidAppId" `
        -- "--android-project-arg=APP_ID=$($t.applicationId)" `
        "--android-project-arg=APP_NAME=$appName" `
        "--android-project-arg=APP_HOST=$($t.projectId).web.app"
      if ($LASTEXITCODE -ne 0) { throw "shorebird patch failed for $($t.name)" }
    }
  }
} finally {
  Copy-Item "$backupDir\google-services.json" $gsTarget -Force
  Copy-Item "$backupDir\shorebird.yaml" $shorebirdTarget -Force
  Remove-Item $backupDir -Recurse -Force -ErrorAction SilentlyContinue
  Write-Host "`n[OK] Restored Client #1 google-services.json and shorebird.yaml." -ForegroundColor DarkGray
}
