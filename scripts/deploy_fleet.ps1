param(
  [string]$TenantsFile = "scripts/tenants.json",
  [switch]$SkipProductionIfCanaryFails = $true
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $TenantsFile)) {
  Write-Host "Missing $TenantsFile. Copy scripts/tenants.sample.json to scripts/tenants.json first." -ForegroundColor Yellow
  exit 1
}

$tenants = Get-Content $TenantsFile -Raw | ConvertFrom-Json

Write-Host "=== [1/4] Running flutter analyze & single Web build ===" -ForegroundColor Cyan
flutter analyze --no-pub
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

flutter build web --release --base-href /app/
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Copy-Item -Path "build\web\*" -Destination "public\app\" -Recurse -Force
node scripts/inject_loader.js

$canary = $tenants | Where-Object { $_.canary -eq $true }
$prod = $tenants | Where-Object { $_.canary -ne $true }

function Deploy-Tenant($t) {
  Write-Host "Deploying $($t.name) ($($t.projectId))..." -ForegroundColor Cyan
  firebase deploy --only hosting,firestore:rules,firestore:indexes --project $t.projectId
  if ($LASTEXITCODE -ne 0) { throw "Deploy failed for $($t.projectId)" }

  if ($t.healthUrl) {
    $res = Invoke-WebRequest -Method Head -Uri $t.healthUrl -UseBasicParsing
    if ($res.StatusCode -ne 200) { throw "Health check returned $($res.StatusCode) for $($t.healthUrl)" }
    Write-Host "Verified HTTP 200 OK: $($t.healthUrl)" -ForegroundColor Green
  }
}

Write-Host "=== [2/4] Deploying Canary Tenant(s) First ===" -ForegroundColor Yellow
foreach ($c in $canary) {
  Deploy-Tenant $c
}

Write-Host "=== [3/4] Promoting to Production Tenants ===" -ForegroundColor Green
foreach ($p in $prod) {
  Deploy-Tenant $p
}

Write-Host "=== [4/4] Fleet Deploy Complete ===" -ForegroundColor Green
