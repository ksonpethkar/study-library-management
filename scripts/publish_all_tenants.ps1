<#
.SYNOPSIS
  Single-command Unified Fleet Release Pipeline (ALL Tenants: Client #1 + Client #2 + Demo).
.DESCRIPTION
  Every time you release a new version:
    1. Builds Client #1 APK (StudyLibrary-arm64-v8a.apk) via publish_latest_build.ps1 (or skips if -SkipPrimary)
    2. Builds Client #2 isolated APK (StudyLibrary-client2-arm64-v8a.apk)
    3. Builds Demo isolated APK (StudyLibrary-demo-arm64-v8a.apk)
    4. Uploads all staged APKs to GitHub Release v<versionName>
    5. Verifies HTTP 200 OK on EVERY APK download URL
    6. Updates apkSizeLabel in scripts/tenants.json
    7. Runs scripts/deploy_fleet.ps1 to deploy Web + update.json to ALL 3 Firebase projects (Canary first!)
#>
param(
  [switch]$SkipPrimary,
  [switch]$SkipWebFleet,
  [switch]$SkipMigrations,
  [switch]$SkipQa
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$Repo = "ksonpethkar/study-library-management"
$pubspec = Get-Content "pubspec.yaml" -Raw -Encoding UTF8
$verMatch = [regex]::Match($pubspec, 'version:\s*([\d.]+)\+(\d+)')
if (-not $verMatch.Success) { throw "Failed to parse pubspec.yaml version" }
$versionName = $verMatch.Groups[1].Value
$versionCode = [int]$verMatch.Groups[2].Value
$Tag = "v$versionName"

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host "  UNIFIED ALL-TENANT RELEASE: $Tag (Build $versionCode)" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# Step 1: Primary (Client #1) APK + GitHub Release + Hosting
if (-not $SkipPrimary) {
  Write-Host "`n[1/5] Building & Publishing Client #1 (Cozy Corner)..." -ForegroundColor Yellow
  & "$PSScriptRoot\publish_latest_build.ps1"
  if ($LASTEXITCODE -ne 0) { throw "publish_latest_build.ps1 failed" }
} else {
  Write-Host "`n[1/5] Skipping Client #1 build (-SkipPrimary)" -ForegroundColor DarkGray
}

# Step 2: Build Isolated Tenant APKs (Client #2 & Demo)
$isolatedTargets = @(
  @{
    ProjectId          = "client2-library-2026"
    ApplicationId      = "com.studyhub.client2"
    AppName            = "Study Library"
    LibraryId          = "default_library"
    GoogleServicesPath = "android_configs\client2-google-services.json"
    OutputApkName      = "StudyLibrary-client2-arm64-v8a.apk"
    DemoMode           = $false
  },
  @{
    ProjectId          = "studyhub-demo-2026"
    ApplicationId      = "com.studyhub.demo"
    AppName            = "StudyHub"
    LibraryId          = "demo_library"
    GoogleServicesPath = "android_configs\demo-google-services.json"
    OutputApkName      = "StudyLibrary-demo-arm64-v8a.apk"
    DemoMode           = $true
  }
)

$stagedApks = @()
$sizeMap = @{}
Write-Host "`n[2/5] Building Isolated APKs for Client #2 & StudyHub Demo..." -ForegroundColor Yellow
foreach ($t in $isolatedTargets) {
  if (-not (Test-Path $t.GoogleServicesPath)) {
    throw "Missing GoogleServicesPath: $($t.GoogleServicesPath)"
  }
  $buildArgs = @{
    ProjectId          = $t.ProjectId
    ApplicationId      = $t.ApplicationId
    AppName            = $t.AppName
    LibraryId          = $t.LibraryId
    GoogleServicesPath = $t.GoogleServicesPath
    OutputApkName      = $t.OutputApkName
  }
  if ($t.DemoMode) { $buildArgs['DemoMode'] = $true }
  & "$PSScriptRoot\build_tenant_apk.ps1" @buildArgs
  if ($LASTEXITCODE -ne 0) { throw "build_tenant_apk.ps1 failed for $($t.ProjectId)" }

  $apkPath = Join-Path "build" $t.OutputApkName
  if (-not (Test-Path $apkPath)) {
    throw "Expected APK not found after build: $apkPath"
  }
  $stagedApks += $apkPath
  $sizeLabel = "$([math]::Round((Get-Item $apkPath).Length / 1MB, 1)) MB"
  $sizeMap[$t.ProjectId] = $sizeLabel
  Write-Host "  Staged $($t.OutputApkName) ($sizeLabel)" -ForegroundColor Green
}

# Step 3: Upload Isolated APKs to GitHub Release $Tag
Write-Host "`n[3/5] Uploading isolated APKs to GitHub Release $Tag..." -ForegroundColor Yellow
foreach ($apk in $stagedApks) {
  & gh release upload $Tag $apk --clobber --repo $Repo
  if ($LASTEXITCODE -ne 0) { throw "gh release upload failed for $apk" }
}

# Step 4: Verify HTTP 200 OK on ALL APK Assets
Write-Host "`n[4/5] Verifying HTTP 200 OK on ALL tenant APK URLs..." -ForegroundColor Yellow
$baseUrl = "https://github.com/$Repo/releases/download/$Tag"
foreach ($assetName in @("StudyLibrary-arm64-v8a.apk", "StudyLibrary-client2-arm64-v8a.apk", "StudyLibrary-demo-arm64-v8a.apk")) {
  $url = "$baseUrl/$assetName"
  $resp = Invoke-WebRequest -Uri $url -Method Head -MaximumRedirection 5 -UseBasicParsing
  if ($resp.StatusCode -lt 200 -or $resp.StatusCode -ge 400) {
    throw "CDN verification failed for $url (HTTP $($resp.StatusCode))"
  }
  Write-Host "  Verified ($($resp.StatusCode)): $assetName" -ForegroundColor Green
}

# Update apkSizeLabel in scripts/tenants.json
$tenantsPath = "scripts\tenants.json"
$tenants = Get-Content $tenantsPath -Raw -Encoding UTF8 | ConvertFrom-Json
foreach ($entry in $tenants) {
  if ($sizeMap.ContainsKey($entry.projectId)) {
    $entry.apkSizeLabel = $sizeMap[$entry.projectId]
  }
}
[System.IO.File]::WriteAllText((Resolve-Path $tenantsPath).Path, ($tenants | ConvertTo-Json -Depth 12), [System.Text.UTF8Encoding]::new($false))

# Step 5: Promote Web + update.json to ALL Projects via deploy_fleet.ps1
if (-not $SkipWebFleet) {
  Write-Host "`n[5/5] Deploying Web & update.json to ALL tenants (Canary first)..." -ForegroundColor Yellow
  $fleetParams = @{}
  if ($SkipMigrations) { $fleetParams['SkipMigrations'] = $true }
  if ($SkipQa) { $fleetParams['SkipQa'] = $true }
  & "$PSScriptRoot\deploy_fleet.ps1" @fleetParams
  if ($LASTEXITCODE -ne 0) { throw "deploy_fleet.ps1 reported failures" }
} else {
  Write-Host "`n[5/5] Skipping Web fleet deploy (-SkipWebFleet)" -ForegroundColor DarkGray
}

Write-Host "`n==========================================================" -ForegroundColor Green
Write-Host "  ALL TENANTS RELEASED: $Tag (Build $versionCode)" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Green
