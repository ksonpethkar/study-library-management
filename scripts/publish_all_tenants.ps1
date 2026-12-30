<#
.SYNOPSIS
  Single-command Dynamic Unified Fleet Release Pipeline (ALL Tenants in scripts/tenants.json).
.DESCRIPTION
  Reads scripts/tenants.json dynamically so Client 2, Client 3, Demo, and every
  future client are automatically built, uploaded, verified, and deployed with zero
  script edits:
    1. Builds Client #1 APK (StudyLibrary-arm64-v8a.apk) via publish_latest_build.ps1 (unless -SkipPrimary)
    2. Dynamically builds isolated APKs for every mode="isolated" tenant in scripts/tenants.json
    3. Uploads all staged APKs to GitHub Release v<versionName>
    4. Verifies HTTP 200 OK on EVERY tenant APK download URL
    5. Updates apkSizeLabel in scripts/tenants.json (UTF-8 no BOM)
    6. Runs scripts/deploy_fleet.ps1 (Canary first, failure-isolated)
#>
param(
  [string]$TenantsFile = "scripts\tenants.json",
  [string]$TargetProject = "",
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

if (-not (Test-Path $TenantsFile)) {
  throw "Missing $TenantsFile"
}
$parsedTenants = Get-Content $TenantsFile -Raw -Encoding UTF8 | ConvertFrom-Json
$allTenants = if ($parsedTenants -is [System.Array]) { $parsedTenants } else { @($parsedTenants) }

# Filter isolated tenants dynamically from tenants.json
$isolatedTargets = @($allTenants | Where-Object { $_.mode -eq "isolated" })
if ($TargetProject) {
  $isolatedTargets = @($isolatedTargets | Where-Object { $_.projectId -eq $TargetProject })
  if ($isolatedTargets.Count -eq 0) {
    Write-Host "No isolated tenant matching '$TargetProject' found in $TenantsFile." -ForegroundColor Yellow
  }
}

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host "  UNIFIED ALL-TENANT RELEASE: $Tag (Build $versionCode)" -ForegroundColor Cyan
Write-Host "  Isolated tenants discovered: $($isolatedTargets.Count)" -ForegroundColor Cyan
foreach ($t in $isolatedTargets) {
  Write-Host "    - $($t.name) ($($t.projectId)) -> $($t.apkAssetName)" -ForegroundColor Gray
}
Write-Host "==========================================================" -ForegroundColor Cyan

# Step 0: Pre-flight check on isolated configs
foreach ($t in $isolatedTargets) {
  if (-not $t.applicationId -or -not $t.googleServicesPath -or -not $t.apkAssetName) {
    throw "Tenant '$($t.projectId)' in $TenantsFile is missing applicationId, googleServicesPath, or apkAssetName."
  }
  if (-not (Test-Path $t.googleServicesPath)) {
    throw "Missing GoogleServicesPath for $($t.projectId): $($t.googleServicesPath)"
  }
}

# Step 1: Primary (Client #1) APK + GitHub Release + Hosting
if (-not $SkipPrimary -and -not $TargetProject) {
  Write-Host "`n[1/5] Building & Publishing Client #1 (Cozy Corner)..." -ForegroundColor Yellow
  & "$PSScriptRoot\publish_latest_build.ps1"
  if ($LASTEXITCODE -ne 0) { throw "publish_latest_build.ps1 failed" }
} else {
  Write-Host "`n[1/5] Skipping Client #1 build" -ForegroundColor DarkGray
}

# Step 2: Build Isolated Tenant APKs dynamically from tenants.json
$stagedApks = @()
$sizeMap = @{}
Write-Host "`n[2/5] Building $($isolatedTargets.Count) Isolated Tenant APK(s)..." -ForegroundColor Yellow
foreach ($t in $isolatedTargets) {
  $libId = if ($t.libraryId) { $t.libraryId } else { "default_library" }
  $appName = if ($t.orgName) { $t.orgName } else { "Study Library" }
  $buildArgs = @{
    ProjectId          = $t.projectId
    ApplicationId      = $t.applicationId
    AppName            = $appName
    LibraryId          = $libId
    GoogleServicesPath = $t.googleServicesPath
    OutputApkName      = $t.apkAssetName
    ShorebirdAppId     = $t.shorebirdAppId
  }
  if ($t.demoMode -eq $true) { $buildArgs['DemoMode'] = $true }
  & "$PSScriptRoot\build_tenant_apk.ps1" @buildArgs
  if ($LASTEXITCODE -ne 0) { throw "build_tenant_apk.ps1 failed for $($t.projectId)" }

  $apkPath = Join-Path "build" $t.apkAssetName
  if (-not (Test-Path $apkPath)) {
    throw "Expected APK not found after build: $apkPath"
  }
  $stagedApks += $apkPath
  $sizeLabel = "$([math]::Round((Get-Item $apkPath).Length / 1MB, 1)) MB"
  $sizeMap[$t.projectId] = $sizeLabel
  Write-Host "  Staged $($t.apkAssetName) ($sizeLabel)" -ForegroundColor Green
}

# Step 3: Upload Isolated APKs to GitHub Release $Tag
Write-Host "`n[3/5] Uploading $($stagedApks.Count) isolated APK(s) to GitHub Release $Tag..." -ForegroundColor Yellow
foreach ($apk in $stagedApks) {
  & gh release upload $Tag $apk --clobber --repo $Repo
  if ($LASTEXITCODE -ne 0) { throw "gh release upload failed for $apk" }
}

# Step 4: Verify HTTP 200 OK on ALL APK Assets
Write-Host "`n[4/5] Verifying HTTP 200 OK on ALL tenant APK URLs..." -ForegroundColor Yellow
$baseUrl = "https://github.com/$Repo/releases/download/$Tag"
$assetsToVerify = @()
if (-not $TargetProject) { $assetsToVerify += "StudyLibrary-arm64-v8a.apk" }
$assetsToVerify += ($isolatedTargets | ForEach-Object { $_.apkAssetName })

foreach ($assetName in $assetsToVerify) {
  $url = "$baseUrl/$assetName"
  $resp = Invoke-WebRequest -Uri $url -Method Head -MaximumRedirection 5 -UseBasicParsing
  if ($resp.StatusCode -lt 200 -or $resp.StatusCode -ge 400) {
    throw "CDN verification failed for $url (HTTP $($resp.StatusCode))"
  }
  Write-Host "  Verified ($($resp.StatusCode)): $assetName" -ForegroundColor Green
}

# Update apkSizeLabel in scripts/tenants.json (UTF-8 no BOM)
$freshTenants = Get-Content $TenantsFile -Raw -Encoding UTF8 | ConvertFrom-Json
foreach ($entry in $freshTenants) {
  if ($sizeMap.ContainsKey($entry.projectId)) {
    $entry.apkSizeLabel = $sizeMap[$entry.projectId]
  }
}
[System.IO.File]::WriteAllText((Resolve-Path $TenantsFile).Path, ($freshTenants | ConvertTo-Json -Depth 12), [System.Text.UTF8Encoding]::new($false))

# Step 5: Promote Web + update.json via deploy_fleet.ps1
if (-not $SkipWebFleet) {
  Write-Host "`n[5/5] Deploying Web & update.json to tenants (Canary first)..." -ForegroundColor Yellow
  $fleetParams = @{}
  if ($TargetProject) { $fleetParams['TargetProject'] = $TargetProject }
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
