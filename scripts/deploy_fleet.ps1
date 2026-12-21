<#
.SYNOPSIS
  Centralised Failure-Isolated Fleet Deployment Script (Canary-First).
.DESCRIPTION
  Reads scripts/tenants.json, runs QA checks, optionally executes versioned
  idempotent DB migrations per isolated project, deploys Canary first, verifies
  HTTP 200 OK, and promotes to all isolated client/demo projects.

  Each organisation runs inside its own try/catch so a failure on one tenant
  NEVER halts or corrupts other organisations. Writes a structured JSON report.
#>
param(
  [string]$TenantsFile = "scripts/tenants.json",
  [string]$TargetProject = "",
  [switch]$SkipMigrations,
  [switch]$SkipQa,
  [switch]$DryRun,
  [string]$LogFile = "build/fleet_deploy_report.json"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $TenantsFile)) {
  Write-Host "Missing $TenantsFile. Copy scripts/tenants.sample.json to scripts/tenants.json first." -ForegroundColor Yellow
  exit 1
}

$allTenants = Get-Content $TenantsFile -Raw -Encoding UTF8 | ConvertFrom-Json
if ($TargetProject) {
  $tenants = @($allTenants | Where-Object { $_.projectId -eq $TargetProject })
  if ($tenants.Count -eq 0) {
    Write-Host "Target project '$TargetProject' not found in $TenantsFile." -ForegroundColor Red
    exit 1
  }
} else {
  $tenants = @($allTenants)
}

if (-not $SkipQa -and -not $DryRun) {
  Write-Host "=== [1/4] Running flutter analyze & changelog sync check ===" -ForegroundColor Cyan
  flutter analyze --no-fatal-infos lib/
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

  flutter test test/system_qa_test.dart --plain-name "Test 250"
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

$report = @()
$anyFailed = $false

function Deploy-Tenant($t) {
  $startedAt = (Get-Date).ToUniversalTime().ToString("o")
  $migStatus = if ($SkipMigrations) { "skipped" } else { "pending" }
  $status = "in_progress"
  $errMsg = ""

  Write-Host "`n---> Deploying $($t.name) ($($t.projectId))..." -ForegroundColor Cyan
  try {
    $libId = if ($t.libraryId) { $t.libraryId } else { "default_library" }

    # Step A: Isolated DB Migration (idempotent)
    if (-not $SkipMigrations) {
      $migArgs = @("scripts/migrate_tenant.mjs", "--project", $t.projectId, "--library", $libId)
      if ($DryRun) { $migArgs += "--dry-run" }
      node @migArgs
      if ($LASTEXITCODE -ne 0) {
        $migStatus = "failed"
        throw "Migration failed for $($t.projectId)"
      }
      $migStatus = if ($DryRun) { "dry_run" } else { "applied" }
    }

    # Step B: Web + Rules + Indexes Deploy
    if ($DryRun) {
      Write-Host "  [DRY RUN] Would deploy $($t.mode) build to $($t.projectId)" -ForegroundColor Yellow
    } elseif ($t.mode -eq "primary") {
      & "$PSScriptRoot\publish_web.ps1"
      if ($LASTEXITCODE -ne 0) { throw "publish_web.ps1 failed for $($t.projectId)" }
      firebase deploy --only firestore:rules,firestore:indexes --project $t.projectId
      if ($LASTEXITCODE -ne 0) { throw "Rules/indexes deploy failed for $($t.projectId)" }
    } else {
      $provArgs = @{
        ProjectId = $t.projectId
        OrgName   = $t.orgName
        LibraryId = $libId
        ApiKey    = $t.apiKey
        AppId     = $t.appId
        SenderId  = $t.senderId
      }
      if ($t.demoMode -eq $true) { $provArgs['DemoMode'] = $true }
      if ($t.skipStorage -eq $true) { $provArgs['SkipStorage'] = $true }
      if ($t.apkAssetName) { $provArgs['ApkAssetName'] = $t.apkAssetName }
      if ($t.apkSizeLabel) { $provArgs['ApkSizeLabel'] = $t.apkSizeLabel }
      & "$PSScriptRoot\provision_new_client.ps1" @provArgs
      if ($LASTEXITCODE -ne 0) { throw "provision_new_client.ps1 failed for $($t.projectId)" }
    }

    # Step C: HTTP 200 Verification
    if ($t.healthUrl -and -not $DryRun) {
      $res = Invoke-WebRequest -Method Head -Uri $t.healthUrl -UseBasicParsing
      if ($res.StatusCode -ne 200) { throw "Health check returned $($res.StatusCode) for $($t.healthUrl)" }
      Write-Host "  Verified HTTP 200 OK: $($t.healthUrl)" -ForegroundColor Green
    }

    $status = "successful"
  } catch {
    $status = "failed"
    $errMsg = $_.Exception.Message
    $script:anyFailed = $true
    Write-Host "  [FAILED] $($t.projectId): $errMsg" -ForegroundColor Red
  }

  $completedAt = (Get-Date).ToUniversalTime().ToString("o")
  $script:report += [PSCustomObject]@{
    name            = $t.name
    projectId       = $t.projectId
    healthUrl       = $t.healthUrl
    status          = $status
    migrationStatus = $migStatus
    startedAt       = $startedAt
    completedAt     = $completedAt
    errorMessage    = $errMsg
  }
}

$canary = @($tenants | Where-Object { $_.canary -eq $true })
$prod = @($tenants | Where-Object { $_.canary -ne $true })

Write-Host "`n=== [2/4] Deploying Canary Tenant(s) First ===" -ForegroundColor Yellow
foreach ($c in $canary) {
  Deploy-Tenant $c
}

if ($canary.Count -gt 0 -and ($report | Where-Object { $_.status -ne "successful" }).Count -gt 0) {
  Write-Host "`n[ABORT] Canary deployment failed — skipping promotion to client & demo projects." -ForegroundColor Red
} else {
  Write-Host "`n=== [3/4] Promoting to Client & Demo Projects ===" -ForegroundColor Green
  foreach ($p in $prod) {
    Deploy-Tenant $p
  }
}

$logDir = Split-Path -Parent $LogFile
if ($logDir -and -not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
$report | ConvertTo-Json -Depth 4 | Set-Content -Path $LogFile -Encoding UTF8

Write-Host "`n=== [4/4] Fleet Deploy Report Written to $LogFile ===" -ForegroundColor Cyan
$report | Format-Table projectId, status, migrationStatus, errorMessage -AutoSize

if ($anyFailed) {
  Write-Host "One or more organisations failed. Healthy organisations remain operational. Retry with -TargetProject <id>." -ForegroundColor Yellow
  exit 1
}
