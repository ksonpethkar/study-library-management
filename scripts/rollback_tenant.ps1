<#
.SYNOPSIS
  Safe Single-Organisation Firebase Hosting Rollback Helper.
.DESCRIPTION
  Lists recent Firebase Hosting releases for a single tenant project and lets
  you roll back Hosting to the previous version WITHOUT touching any other
  organisation or database.
#>
param(
  [Parameter(Mandatory = $true)]
  [string]$ProjectId,
  [string]$VersionId = ""
)

$ErrorActionPreference = "Stop"

Write-Host "=== Firebase Hosting Rollback Check for $ProjectId ===" -ForegroundColor Cyan
if (-not $VersionId) {
  Write-Host "Listing recent Hosting releases (copy the target version ID to re-run with -VersionId):" -ForegroundColor Yellow
  firebase hosting:releases:list --project $ProjectId
  Write-Host "`nTo clone/rollback to a previous version run:" -ForegroundColor Green
  Write-Host "  firebase hosting:clone <SOURCE_SITE>:<SOURCE_CHANNEL> <TARGET_SITE>:live --project $ProjectId" -ForegroundColor White
  exit 0
}

Write-Host "Rolling back $ProjectId live site to version $VersionId..." -ForegroundColor Yellow
firebase hosting:clone "${ProjectId}:${VersionId}" "${ProjectId}:live" --project $ProjectId
if ($LASTEXITCODE -ne 0) {
  Write-Host "Rollback failed for $ProjectId" -ForegroundColor Red
  exit $LASTEXITCODE
}
Write-Host "Rollback completed for $ProjectId ✓" -ForegroundColor Green
