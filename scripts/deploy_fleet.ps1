<#
.SYNOPSIS
  Single-Push Fleet Deployment Script (Canary-First).
.DESCRIPTION
  Reads scripts/tenants.json, validates analyzer + Test 250, deploys Canary
  (Client 1) first via publish_web.ps1, verifies HTTP 200 OK, and then deploys
  every isolated client / demo project via provision_new_client.ps1.
#>
param(
  [string]$TenantsFile = "scripts/tenants.json"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $TenantsFile)) {
  Write-Host "Missing $TenantsFile. Copy scripts/tenants.sample.json to scripts/tenants.json first." -ForegroundColor Yellow
  exit 1
}

$tenants = Get-Content $TenantsFile -Raw -Encoding UTF8 | ConvertFrom-Json

Write-Host "=== [1/4] Running flutter analyze & changelog sync check ===" -ForegroundColor Cyan
flutter analyze --no-fatal-infos lib/
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

flutter test test/system_qa_test.dart --plain-name "Test 250"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$canary = $tenants | Where-Object { $_.canary -eq $true }
$prod = $tenants | Where-Object { $_.canary -ne $true }

function Deploy-Tenant($t) {
  Write-Host "`nDeploying $($t.name) ($($t.projectId))..." -ForegroundColor Cyan
  if ($t.mode -eq "primary") {
    & "$PSScriptRoot\publish_web.ps1"
    if ($LASTEXITCODE -ne 0) { throw "publish_web.ps1 failed for $($t.projectId)" }
    firebase deploy --only firestore:rules,firestore:indexes --project $t.projectId
    if ($LASTEXITCODE -ne 0) { throw "Rules/indexes deploy failed for $($t.projectId)" }
  } else {
    $args = @{
      ProjectId = $t.projectId
      OrgName   = $t.orgName
      LibraryId = $t.libraryId
      ApiKey    = $t.apiKey
      AppId     = $t.appId
      SenderId  = $t.senderId
    }
    if ($t.demoMode -eq $true) { $args['DemoMode'] = $true }
    if ($t.skipStorage -eq $true) { $args['SkipStorage'] = $true }
    & "$PSScriptRoot\provision_new_client.ps1" @args
    if ($LASTEXITCODE -ne 0) { throw "provision_new_client.ps1 failed for $($t.projectId)" }
  }

  if ($t.healthUrl) {
    $res = Invoke-WebRequest -Method Head -Uri $t.healthUrl -UseBasicParsing
    if ($res.StatusCode -ne 200) { throw "Health check returned $($res.StatusCode) for $($t.healthUrl)" }
    Write-Host "Verified HTTP 200 OK: $($t.healthUrl)" -ForegroundColor Green
  }
}

Write-Host "`n=== [2/4] Deploying Canary Tenant(s) First ===" -ForegroundColor Yellow
foreach ($c in $canary) {
  Deploy-Tenant $c
}

Write-Host "`n=== [3/4] Promoting to All Client & Demo Projects ===" -ForegroundColor Green
foreach ($p in $prod) {
  Deploy-Tenant $p
}

Write-Host "`n=== [4/4] Single-Push Fleet Deploy Complete ===" -ForegroundColor Green
