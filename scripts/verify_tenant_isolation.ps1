<#
.SYNOPSIS
  Post-Deploy Live Multi-Tenant Isolation Verifier.
.DESCRIPTION
  Checks a live client or demo site to verify:
  1. /app/favicon.png returns HTTP 200 with Content-Type: image/png (never text/html)
  2. /app/assets/assets/images/app_logo.png does NOT match Client #1's SHA-256 hash
  3. /update.json is valid JSON with NO UTF-8 BOM
  4. /app/main.dart.js contains ONLY the target projectId and no unauthorized Demo leak
#>
param(
  [Parameter(Mandatory = $true)]
  [string]$ProjectId,
  [switch]$DemoMode
)

$ErrorActionPreference = "Stop"
$base = "https://$ProjectId.web.app"
$ts = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
$failed = $false

Write-Host "`n=== Verifying Live Isolation for $ProjectId ($base) ===" -ForegroundColor Cyan

# 1. Favicon must be a real PNG (never SPA text/html rewrite)
$fav = Invoke-WebRequest -Method Head -Uri "$base/app/favicon.png?t=$ts" -UseBasicParsing -TimeoutSec 10
$favType = $fav.Headers["Content-Type"]
if ($fav.StatusCode -ne 200 -or $favType -notmatch '^image/png') {
  Write-Host "  [FAIL] /app/favicon.png returned HTTP $($fav.StatusCode) ($favType)" -ForegroundColor Red
  $failed = $true
} else {
  Write-Host "  [PASS] /app/favicon.png is image/png ($($fav.Headers['Content-Length']) bytes)" -ForegroundColor Green
}

# 2. Bundled app_logo.png must NOT match Client #1's hash for non-primary tenants
if ($ProjectId -ne "study-lib-mgmt-2026") {
  $c1Logo = Join-Path (Split-Path -Parent $PSScriptRoot) "assets\images\app_logo.png"
  $c1Hash = (Get-FileHash -Path $c1Logo -Algorithm SHA256).Hash
  $tmpLogo = [System.IO.Path]::GetTempFileName()
  try {
    Invoke-WebRequest -Uri "$base/app/assets/assets/images/app_logo.png?t=$ts" -OutFile $tmpLogo -UseBasicParsing -TimeoutSec 15
    $liveHash = (Get-FileHash -Path $tmpLogo -Algorithm SHA256).Hash
    if ($liveHash -eq $c1Hash) {
      Write-Host "  [FAIL] app_logo.png MATCHES Client #1 (SHA-256 leak)!" -ForegroundColor Red
      $failed = $true
    } else {
      Write-Host "  [PASS] app_logo.png is neutral/unique (SHA-256 != Client #1)" -ForegroundColor Green
    }
  } finally {
    Remove-Item $tmpLogo -Force -ErrorAction SilentlyContinue
  }
}

# 3. update.json must be BOM-free valid JSON
$upd = Invoke-WebRequest -Uri "$base/update.json?t=$ts" -UseBasicParsing -TimeoutSec 10
$hasBom = ($upd.RawContentStream.ToArray()[0] -eq 0xEF)
if ($hasBom) {
  Write-Host "  [FAIL] /update.json has UTF-8 BOM!" -ForegroundColor Red
  $failed = $true
} else {
  $j = $upd.Content | ConvertFrom-Json
  Write-Host "  [PASS] /update.json valid, BOM=False, android=$($j.android.versionName)" -ForegroundColor Green
}

# 4. main.dart.js isolation check
$js = (Invoke-WebRequest -Uri "$base/app/main.dart.js?t=$ts" -UseBasicParsing -TimeoutSec 25).Content
if (-not $js.Contains($ProjectId)) {
  Write-Host "  [FAIL] main.dart.js missing target projectId '$ProjectId'" -ForegroundColor Red
  $failed = $true
} elseif ($ProjectId -ne "study-lib-mgmt-2026" -and $js.Contains("study-lib-mgmt-2026")) {
  Write-Host "  [FAIL] main.dart.js leaks 'study-lib-mgmt-2026'!" -ForegroundColor Red
  $failed = $true
} elseif (-not $DemoMode -and $js.Contains("Interactive Full-Feature SaaS Demo")) {
  Write-Host "  [FAIL] Non-demo main.dart.js contains Demo Mode string!" -ForegroundColor Red
  $failed = $true
} else {
  Write-Host "  [PASS] main.dart.js scoped exclusively to $ProjectId (DemoMode=$DemoMode)" -ForegroundColor Green
}

if ($failed) {
  Write-Host "Isolation verification FAILED for $ProjectId!" -ForegroundColor Red
  exit 1
}
Write-Host "All live isolation checks PASSED for $ProjectId!" -ForegroundColor Green
