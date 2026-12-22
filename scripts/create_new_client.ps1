<#
.SYNOPSIS
  One-Command New Isolated Client Provisioning Wizard (Client 2 / Client 3 Blueprint).
.DESCRIPTION
  Automates end-to-end onboarding for every new isolated white-label client:
    1. Checks Firebase CLI auth & creates the dedicated Spark free-tier project (if missing)
    2. Registers isolated Web App + Android App (com.studyhub.clientN)
    3. Saves android_configs/clientN-google-services.json (UTF-8 no BOM)
    4. Appends the complete tenant record to scripts/tenants.json (UTF-8 no BOM)
    5. Runs Pre-Flight Check: verifies Cloud Firestore API status & prints exact Console URLs + SHA-1 reminder
    6. Builds the isolated arm64-v8a APK via build_tenant_apk.ps1 (unless -SkipApk)
    7. If Firestore is ready and not -SkipDeploy: uploads APK, deploys Web + rules, and runs verify_tenant_isolation.ps1
.EXAMPLE
  .\scripts\create_new_client.ps1 -ClientNumber 4
  .\scripts\create_new_client.ps1 -ClientNumber 4 -OrgName "ABC Study Hub" -SkipApk
#>
param(
  [Parameter(Mandatory = $true)]
  [int]$ClientNumber,
  [string]$ProjectId = "",
  [string]$DisplayName = "",
  [string]$OrgName = "Study Library",
  [string]$LibraryId = "default_library",
  [string]$ApplicationId = "",
  [string]$ApkAssetName = "",
  [switch]$SkipApk,
  [switch]$SkipDeploy
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

if (-not $ProjectId)     { $ProjectId     = "client$ClientNumber-library-2026" }
if (-not $DisplayName)   { $DisplayName   = "Client $ClientNumber Library" }
if (-not $ApplicationId) { $ApplicationId = "com.studyhub.client$ClientNumber" }
if (-not $ApkAssetName)  { $ApkAssetName  = "StudyLibrary-client$ClientNumber-arm64-v8a.apk" }
$gsRelative = "android_configs\client$ClientNumber-google-services.json"
$gsFull     = Join-Path $root $gsRelative
$tenantsPath = Join-Path $root "scripts\tenants.json"
$Repo = "ksonpethkar/study-library-management"

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host "  StudyHub — New Client Wizard (Client #$ClientNumber)" -ForegroundColor Cyan
Write-Host "  Project ID:     $ProjectId" -ForegroundColor Gray
Write-Host "  Display Name:   $DisplayName" -ForegroundColor Gray
Write-Host "  Org Name:       $OrgName" -ForegroundColor Gray
Write-Host "  Application ID: $ApplicationId" -ForegroundColor Gray
Write-Host "  APK Asset:      $ApkAssetName" -ForegroundColor Gray
Write-Host "==========================================================" -ForegroundColor Cyan

# [1/6] Verify Firebase CLI login
Write-Host "`n[1/6] Checking Firebase CLI authentication..." -ForegroundColor Yellow
$projListRaw = firebase projects:list --json --non-interactive 2>&1
if ($LASTEXITCODE -ne 0) {
  throw "Firebase CLI is not authenticated. Run 'firebase login' first."
}
$projectsJson = ($projListRaw | Out-String) | ConvertFrom-Json
$existingProj = $projectsJson.result | Where-Object { $_.projectId -eq $ProjectId }

if (-not $existingProj) {
  Write-Host "  Creating new Firebase project: $ProjectId ($DisplayName)..." -ForegroundColor Cyan
  firebase projects:create $ProjectId --display-name "$DisplayName" --non-interactive
  if ($LASTEXITCODE -ne 0) { throw "Failed to create Firebase project $ProjectId" }
} else {
  Write-Host "  Project $ProjectId already exists." -ForegroundColor Green
}

# [2/6] Register Web & Android Apps (idempotent)
Write-Host "`n[2/6] Ensuring isolated Web & Android apps exist..." -ForegroundColor Yellow
$appsRaw = firebase apps:list --project $ProjectId --json --non-interactive | Out-String
$apps = ($appsRaw | ConvertFrom-Json).result

$webApp = $apps | Where-Object { $_.platform -eq "WEB" } | Select-Object -First 1
if (-not $webApp) {
  Write-Host "  Creating Web App..." -ForegroundColor Cyan
  firebase apps:create WEB "$DisplayName Web" --project $ProjectId --non-interactive | Out-Null
  $apps = ((firebase apps:list --project $ProjectId --json --non-interactive | Out-String) | ConvertFrom-Json).result
  $webApp = $apps | Where-Object { $_.platform -eq "WEB" } | Select-Object -First 1
}
$webSdk = ((firebase apps:sdkconfig WEB $webApp.appId --project $ProjectId --json --non-interactive | Out-String) | ConvertFrom-Json).result.sdkConfig
Write-Host "  Web App ready: $($webApp.appId)" -ForegroundColor Green

$androidApp = $apps | Where-Object { $_.platform -eq "ANDROID" -and $_.packageName -eq $ApplicationId } | Select-Object -First 1
if (-not $androidApp) {
  Write-Host "  Creating Android App ($ApplicationId)..." -ForegroundColor Cyan
  firebase apps:create ANDROID "$DisplayName Android" --package-name $ApplicationId --project $ProjectId --non-interactive | Out-Null
  $apps = ((firebase apps:list --project $ProjectId --json --non-interactive | Out-String) | ConvertFrom-Json).result
  $androidApp = $apps | Where-Object { $_.platform -eq "ANDROID" -and $_.packageName -eq $ApplicationId } | Select-Object -First 1
}
Write-Host "  Android App ready: $($androidApp.appId) ($ApplicationId)" -ForegroundColor Green

# [3/6] Save google-services.json (UTF-8 no BOM)
Write-Host "`n[3/6] Downloading $gsRelative (UTF-8 no BOM)..." -ForegroundColor Yellow
$gsDir = Split-Path -Parent $gsFull
if (-not (Test-Path $gsDir)) { New-Item -ItemType Directory -Path $gsDir -Force | Out-Null }
$gsJson = ((firebase apps:sdkconfig ANDROID $androidApp.appId --project $ProjectId --json --non-interactive | Out-String) | ConvertFrom-Json).result.fileContents
if (-not $gsJson) { throw "Failed to download google-services.json for $($androidApp.appId)" }
[System.IO.File]::WriteAllText($gsFull, $gsJson, [System.Text.UTF8Encoding]::new($false))
Write-Host "  Saved $gsRelative" -ForegroundColor Green

# [4/6] Upsert into scripts/tenants.json (UTF-8 no BOM)
Write-Host "`n[4/6] Registering in scripts/tenants.json..." -ForegroundColor Yellow
$tenants = @(Get-Content $tenantsPath -Raw -Encoding UTF8 | ConvertFrom-Json)
$existingEntry = $tenants | Where-Object { $_.projectId -eq $ProjectId }
$newEntry = [PSCustomObject]@{
  name               = $DisplayName
  projectId          = $ProjectId
  canary             = $false
  mode               = "isolated"
  orgName            = $OrgName
  libraryId          = $LibraryId
  apiKey             = $webSdk.apiKey
  appId              = $webSdk.appId
  senderId           = $webSdk.messagingSenderId
  demoMode           = $false
  skipStorage        = $true
  apkAssetName       = $ApkAssetName
  apkSizeLabel       = "56.5 MB"
  applicationId      = $ApplicationId
  googleServicesPath = $gsRelative
  healthUrl          = "https://$ProjectId.web.app/app/"
}

if (-not $existingEntry) {
  $tenants += $newEntry
} else {
  Write-Host "  Tenant entry already exists in tenants.json; keeping existing record." -ForegroundColor Gray
}
[System.IO.File]::WriteAllText($tenantsPath, ($tenants | ConvertTo-Json -Depth 12), [System.Text.UTF8Encoding]::new($false))
Write-Host "  Updated scripts/tenants.json" -ForegroundColor Green

# [5/6] Pre-Flight Check: Firestore API + SHA-1 Fingerprint Reminder
Write-Host "`n[5/6] Pre-Flight Check (Firestore API & Google Sign-In SHA-1)..." -ForegroundColor Yellow
$fsReady = $false
$fsCheck = firebase firestore:databases:list --project $ProjectId --non-interactive 2>&1
if ($LASTEXITCODE -eq 0) {
  $fsReady = $true
  Write-Host "  Firestore API & database check: READY" -ForegroundColor Green
} else {
  Write-Host "  [ACTION REQUIRED] Cloud Firestore is NOT enabled yet on $ProjectId." -ForegroundColor Red
  Write-Host "    1. Firestore:      https://console.firebase.google.com/project/$ProjectId/firestore" -ForegroundColor Yellow
  Write-Host "       -> Click 'Create database' (asia-south1, Production mode, Spark free tier)" -ForegroundColor Gray
  Write-Host "    2. Authentication: https://console.firebase.google.com/project/$ProjectId/authentication" -ForegroundColor Yellow
  Write-Host "       -> Click 'Get Started' -> Enable Email/Password & Google Sign-In" -ForegroundColor Gray
}

# Print Release Keystore SHA-1 if key.properties exists (never prints passwords)
$keyPropsPath = Join-Path $root "android\key.properties"
if ((Test-Path $keyPropsPath) -and (Get-Command keytool -ErrorAction SilentlyContinue)) {
  $kp = @{}
  Get-Content $keyPropsPath | ForEach-Object {
    if ($_ -match '^([^=]+)=(.*)$') { $kp[$matches[1].Trim()] = $matches[2].Trim() }
  }
  if ($kp['storeFile'] -and $kp['storePassword'] -and $kp['keyAlias']) {
    $storePath = if ([System.IO.Path]::IsPathRooted($kp['storeFile'])) { $kp['storeFile'] } else { Join-Path (Join-Path $root "android") $kp['storeFile'] }
    if (Test-Path $storePath) {
      $shaLine = keytool -list -v -keystore $storePath -alias $kp['keyAlias'] -storepass $kp['storePassword'] 2>$null | Select-String "SHA1:" | Select-Object -First 1
      if ($shaLine) {
        Write-Host "  [SHA-1 FOR GOOGLE SIGN-IN] Add this fingerprint in Firebase Console -> Project Settings -> Android App:" -ForegroundColor Cyan
        Write-Host "    $($shaLine.Line.Trim())" -ForegroundColor White
        Write-Host "    https://console.firebase.google.com/project/$ProjectId/settings/general" -ForegroundColor Gray
      }
    }
  }
}

# [6/6] Build isolated APK + Optional Deploy & Verify
if (-not $SkipApk) {
  Write-Host "`n[6/6] Building isolated APK ($ApkAssetName)..." -ForegroundColor Yellow
  & "$PSScriptRoot\build_tenant_apk.ps1" `
    -ProjectId $ProjectId `
    -ApplicationId $ApplicationId `
    -AppName $OrgName `
    -LibraryId $LibraryId `
    -GoogleServicesPath $gsRelative `
    -OutputApkName $ApkAssetName
  if ($LASTEXITCODE -ne 0) { throw "build_tenant_apk.ps1 failed for $ProjectId" }

  $apkPath = Join-Path "build" $ApkAssetName
  $sizeLabel = "$([math]::Round((Get-Item $apkPath).Length / 1MB, 1)) MB"
  Write-Host "  Built $apkPath ($sizeLabel)" -ForegroundColor Green

  $tenantsNow = Get-Content $tenantsPath -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($e in $tenantsNow) { if ($e.projectId -eq $ProjectId) { $e.apkSizeLabel = $sizeLabel } }
  [System.IO.File]::WriteAllText($tenantsPath, ($tenantsNow | ConvertTo-Json -Depth 12), [System.Text.UTF8Encoding]::new($false))
} else {
  Write-Host "`n[6/6] Skipping APK build (-SkipApk)" -ForegroundColor DarkGray
}

if (-not $SkipDeploy -and $fsReady) {
  $pubspec = Get-Content "pubspec.yaml" -Raw -Encoding UTF8
  $ver = [regex]::Match($pubspec, 'version:\s*([\d.]+)\+').Groups[1].Value
  $Tag = "v$ver"
  if (-not $SkipApk) {
    Write-Host "`nUploading $ApkAssetName to GitHub Release $Tag..." -ForegroundColor Yellow
    & gh release upload $Tag (Join-Path "build" $ApkAssetName) --clobber --repo $Repo
    if ($LASTEXITCODE -ne 0) { throw "gh release upload failed for $ApkAssetName" }
  }
  & "$PSScriptRoot\deploy_fleet.ps1" -TargetProject $ProjectId -SkipMigrations -SkipQa
  if ($LASTEXITCODE -ne 0) { throw "deploy_fleet.ps1 failed for $ProjectId" }
  & "$PSScriptRoot\verify_tenant_isolation.ps1" -ProjectId $ProjectId
} elseif (-not $fsReady) {
  Write-Host "`nSkipped Hosting/Rules deploy because Firestore API is not enabled yet." -ForegroundColor Yellow
  Write-Host "After enabling Firestore & Auth above, run:" -ForegroundColor Cyan
  Write-Host "  .\scripts\deploy_fleet.ps1 -TargetProject $ProjectId -SkipMigrations -SkipQa" -ForegroundColor White
  Write-Host "  .\scripts\verify_tenant_isolation.ps1 -ProjectId $ProjectId" -ForegroundColor White
}

Write-Host "`n=== Super Admin Registration Summary ===" -ForegroundColor Cyan
Write-Host "  Project ID:     $ProjectId"
Write-Host "  Org Name:       $OrgName"
Write-Host "  Library ID:     $LibraryId"
Write-Host "  Web App ID:     $($webSdk.appId)"
Write-Host "  Web apiKey:     $($webSdk.apiKey)"
Write-Host "  Sender ID:      $($webSdk.messagingSenderId)"
Write-Host "  Application ID: $ApplicationId"
Write-Host "  APK Asset:      $ApkAssetName"
Write-Host "  Web URLs:       https://$ProjectId.web.app/app/ | /download/ | /seats/"
