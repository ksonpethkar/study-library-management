# Usage: .\scripts\update_version.ps1 [-Version "1.5.61"] [-BuildNumber 2078] [-SyncAndroid]
# Synchronizes version across pubspec.yaml, AppConstants, WhatsNewService, version.json, and all update.json mirrors.
param(
    [string]$Version = "",
    [int]$BuildNumber = 0,
    [switch]$SyncAndroid
)

$ErrorActionPreference = 'Stop'

$pubspecPath = "pubspec.yaml"
$pubspec = Get-Content $pubspecPath -Raw -Encoding UTF8

if ($Version -ne "" -and $BuildNumber -gt 0) {
    $pubspec = $pubspec -replace 'version:\s*[\d.]+\+\d+', "version: $Version+$BuildNumber"
    Set-Content -Path $pubspecPath -Value $pubspec -Encoding UTF8 -NoNewline
    $versionName = $Version
    $versionCode = $BuildNumber
} else {
    $verMatch = [regex]::Match($pubspec, 'version:\s*([\d.]+)\+(\d+)')
    if (-not $verMatch.Success) {
        throw "Could not parse version in pubspec.yaml"
    }
    $versionName = $verMatch.Groups[1].Value
    $versionCode = [int]$verMatch.Groups[2].Value
}

Write-Host "Synchronizing Version: $versionName+$versionCode" -ForegroundColor Cyan

# 1. Sync lib/core/constants/app_constants.dart
$appConstPath = "lib\core\constants\app_constants.dart"
if (Test-Path $appConstPath) {
    $appConst = Get-Content $appConstPath -Raw -Encoding UTF8
    $appConst = $appConst -replace "static const String appVersion = '[^']*';", "static const String appVersion = '$versionName';"
    $appConst = $appConst -replace "static const int buildNumber = \d+;", "static const int buildNumber = $versionCode;"
    Set-Content -Path $appConstPath -Value $appConst -Encoding UTF8 -NoNewline
}

# 2. Sync lib/services/whats_new_service.dart
$whatsNewPath = "lib\services\whats_new_service.dart"
if (Test-Path $whatsNewPath) {
    $wn = Get-Content $whatsNewPath -Raw -Encoding UTF8
    $wn = $wn -replace "static const String currentVersionIdentifier = '[^']*';", "static const String currentVersionIdentifier = '$versionName+$versionCode';"
    Set-Content -Path $whatsNewPath -Value $wn -Encoding UTF8 -NoNewline
}

# 3. Sync public/version.json and ..\public\version.json
$verJsonObj = @{
    app_name = "study_library"
    version = $versionName
    build_number = "$versionCode"
    package_name = "study_library"
} | ConvertTo-Json -Compress
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path (Get-Location).Path "public\version.json"), $verJsonObj, $utf8NoBom)
if (Test-Path "..\public\version.json") {
    [System.IO.File]::WriteAllText((Resolve-Path "..\public\version.json").Path, $verJsonObj, $utf8NoBom)
}

# 4. Sync update.json (web channel always; android channel if -SyncAndroid)
$targetPath = if (Test-Path "public\update.json") { "public\update.json" } else { "update.json" }
$updateJson = Get-Content $targetPath -Raw -Encoding UTF8 | ConvertFrom-Json

if (-not $updateJson.web) {
    $updateJson | Add-Member -MemberType NoteProperty -Name "web" -Value ([PSCustomObject]@{})
}
$updateJson.web.version = $versionName
$updateJson.web.buildNumber = $versionCode
$updateJson.web.buildDate = (Get-Date -Format 'yyyy-MM-dd')

if (-not $updateJson.changelog -or $updateJson.changelog.Count -eq 0) {
    throw "update.json has no changelog entries. Add a changelog[0] entry for $versionName+$versionCode first."
}
$topEntry = $updateJson.changelog[0]
if ($topEntry.version -ne $versionName -or [int]$topEntry.buildNumber -ne $versionCode) {
    throw "STALE CHANGELOG: update.json changelog[0] is $($topEntry.version)+$($topEntry.buildNumber), expected $versionName+$versionCode. Prepend the new release notes to update.json before bumping!"
}
if ($topEntry.highlights -and $topEntry.highlights.Count -gt 0) {
    $joined = ($topEntry.highlights -join " • ")
    $updateJson | Add-Member -MemberType NoteProperty -Name "releaseNotes" -Value "v$versionName (Build $versionCode): $joined" -Force
}

if ($SyncAndroid) {
    $repo = "ksonpethkar/study-library-management"
    $baseUrl = "https://github.com/$repo/releases/download/v$versionName"
    if (-not $updateJson.android) {
        $updateJson | Add-Member -MemberType NoteProperty -Name "android" -Value ([PSCustomObject]@{})
    }
    $setProp = {
        param($obj, $name, $val)
        $obj | Add-Member -MemberType NoteProperty -Name $name -Value $val -Force
    }
    & $setProp $updateJson.android "versionCode" $versionCode
    & $setProp $updateJson.android "versionName" "$versionName+$versionCode"
    & $setProp $updateJson.android "downloadUrl" "$baseUrl/StudyLibrary-arm64-v8a.apk"
    & $setProp $updateJson.android "apkUrl" "$baseUrl/StudyLibrary-arm64-v8a.apk"
    & $setProp $updateJson.android "arm64DownloadUrl" "$baseUrl/StudyLibrary-arm64-v8a.apk"
    & $setProp $updateJson.android "releaseUrl" "https://github.com/$repo/releases/tag/v$versionName"
    & $setProp $updateJson.android "releasedAt" (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")

    & $setProp $updateJson "versionCode" $versionCode
    & $setProp $updateJson "latestVersionCode" $versionCode
    & $setProp $updateJson "latestBuild" $versionCode
    & $setProp $updateJson "latestVersion" $versionName
    & $setProp $updateJson "versionName" "$versionName+$versionCode"
    & $setProp $updateJson "arm64DownloadUrl" "$baseUrl/StudyLibrary-arm64-v8a.apk"
    & $setProp $updateJson "downloadUrl" "$baseUrl/StudyLibrary-arm64-v8a.apk"
}

$jsonStr = $updateJson | ConvertTo-Json -Depth 12
foreach ($dest in @("public\update.json", "update.json", "..\public\update.json", "..\update.json")) {
    $parentDir = Split-Path $dest -Parent
    if ($parentDir -eq "" -or (Test-Path $parentDir)) {
        [System.IO.File]::WriteAllText((Join-Path (Get-Location).Path $dest), $jsonStr, (New-Object System.Text.UTF8Encoding($false)))
    }
}

Write-Host "Version manifest & constants synchronized to $versionName+$versionCode." -ForegroundColor Green
