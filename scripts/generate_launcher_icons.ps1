<#
.SYNOPSIS
  Generates Android adaptive + legacy launcher icons and updates values/colors.xml
  using Windows System.Drawing (zero external dependencies).
.DESCRIPTION
  - Custom tenant logo: pass -SourceImage <path>. Samples corner pixel for background
    unless -BackgroundHex is specified. Pads logo safely inside Android's adaptive mask.
  - Neutral SaaS default: pass -UseNeutralDefault. Generates exact #8F4C36 glyph on
    #FFDBD0 background across all mipmap-* and drawable-* densities and sets
    ic_launcher_background to #FFDBD0 (never #382820).
#>
param(
  [string]$SourceImage = "",
  [string]$BackgroundHex = "",
  [string]$TargetResDir = "",
  [switch]$UseNeutralDefault,
  [double]$LegacyPadding = 0.04,
  [double]$AdaptiveForegroundScale = 0.66
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing

$root = Split-Path -Parent $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($TargetResDir)) {
  $TargetResDir = Join-Path $root "android\app\src\main\res"
} elseif (-not [System.IO.Path]::IsPathRooted($TargetResDir)) {
  $TargetResDir = [System.IO.Path]::GetFullPath((Join-Path (Get-Location).Path $TargetResDir))
}

if ($UseNeutralDefault) {
  $SourceImage = Join-Path $root "assets\neutral_defaults\Icon-512.png"
  if ([string]::IsNullOrWhiteSpace($BackgroundHex)) {
    $BackgroundHex = "#FFDBD0"
  }
  $LegacyPadding = 0.0
  # Icon-512.png already fills a circular #FFDBD0 canvas with balanced #8F4C36 glyph.
  $AdaptiveForegroundScale = 0.72
}

if ([string]::IsNullOrWhiteSpace($SourceImage) -or -not (Test-Path $SourceImage)) {
  throw "SourceImage not found: $SourceImage"
}

$srcFull = (Resolve-Path $SourceImage).Path
$srcImg = [System.Drawing.Image]::FromFile($srcFull)
try {
  $srcBmp = New-Object System.Drawing.Bitmap($srcImg)
  try {
    if ([string]::IsNullOrWhiteSpace($BackgroundHex)) {
      $c = $srcBmp.GetPixel([Math]::Min(2, $srcBmp.Width - 1), [Math]::Min(2, $srcBmp.Height - 1))
      if ($c.A -lt 200) {
        $BackgroundHex = "#FFFFFF"
      } else {
        $BackgroundHex = "#{0:X2}{1:X2}{2:X2}" -f $c.R, $c.G, $c.B
      }
    }

    if ($BackgroundHex -notmatch '^#[0-9A-Fa-f]{6}$') {
      throw "Invalid BackgroundHex: $BackgroundHex"
    }
    $bgColor = [System.Drawing.ColorTranslator]::FromHtml($BackgroundHex)

    function Save-CenteredIcon {
      param(
        [System.Drawing.Bitmap]$BitmapSrc,
        [string]$OutPath,
        [int]$CanvasSize,
        [int]$DrawSize,
        [bool]$TransparentBg
      )
      $parent = Split-Path -Parent $OutPath
      if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
      }
      $outBmp = New-Object System.Drawing.Bitmap($CanvasSize, $CanvasSize, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
      $g = [System.Drawing.Graphics]::FromImage($outBmp)
      try {
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
        if ($TransparentBg) {
          $g.Clear([System.Drawing.Color]::Transparent)
        } else {
          $g.Clear($bgColor)
        }
        $aspect = [double]$BitmapSrc.Width / [double]$BitmapSrc.Height
        if ($aspect -ge 1.0) {
          $w = $DrawSize
          $h = [int][Math]::Round($DrawSize / $aspect)
        } else {
          $h = $DrawSize
          $w = [int][Math]::Round($DrawSize * $aspect)
        }
        $x = [int][Math]::Round(($CanvasSize - $w) / 2.0)
        $y = [int][Math]::Round(($CanvasSize - $h) / 2.0)
        $rect = New-Object System.Drawing.Rectangle($x, $y, $w, $h)
        $g.DrawImage($BitmapSrc, $rect)
      } finally {
        $g.Dispose()
      }
      try {
        $outBmp.Save($OutPath, [System.Drawing.Imaging.ImageFormat]::Png)
      } finally {
        $outBmp.Dispose()
      }
    }

    $legacyMap = [ordered]@{
      "mipmap-mdpi\ic_launcher.png"    = 48
      "mipmap-hdpi\ic_launcher.png"    = 72
      "mipmap-xhdpi\ic_launcher.png"   = 96
      "mipmap-xxhdpi\ic_launcher.png"  = 144
      "mipmap-xxxhdpi\ic_launcher.png" = 192
    }
    foreach ($rel in $legacyMap.Keys) {
      $sz = $legacyMap[$rel]
      $draw = [int][Math]::Round($sz * (1.0 - (2.0 * $LegacyPadding)))
      Save-CenteredIcon -BitmapSrc $srcBmp -OutPath (Join-Path $TargetResDir $rel) -CanvasSize $sz -DrawSize $draw -TransparentBg $false
    }

    $adaptiveMap = [ordered]@{
      "drawable-mdpi\ic_launcher_foreground.png"    = 108
      "drawable-hdpi\ic_launcher_foreground.png"    = 162
      "drawable-xhdpi\ic_launcher_foreground.png"   = 216
      "drawable-xxhdpi\ic_launcher_foreground.png"  = 324
      "drawable-xxxhdpi\ic_launcher_foreground.png" = 432
    }
    foreach ($rel in $adaptiveMap.Keys) {
      $sz = $adaptiveMap[$rel]
      $draw = [int][Math]::Round($sz * $AdaptiveForegroundScale)
      Save-CenteredIcon -BitmapSrc $srcBmp -OutPath (Join-Path $TargetResDir $rel) -CanvasSize $sz -DrawSize $draw -TransparentBg $true
    }

    # Update ic_launcher_background in values/colors.xml
    $colorsPath = Join-Path $TargetResDir "values\colors.xml"
    if (Test-Path $colorsPath) {
      $colorsXml = [System.IO.File]::ReadAllText($colorsPath, [System.Text.Encoding]::UTF8)
      $newXml = [regex]::Replace(
        $colorsXml,
        '(<color\s+name="ic_launcher_background">)(.*?)(</color>)',
        "`${1}$BackgroundHex`${3}"
      )
      [System.IO.File]::WriteAllText($colorsPath, $newXml, [System.Text.UTF8Encoding]::new($false))
    }

    Write-Host "  [OK] Generated Android launcher icons (bg=$BackgroundHex) from $(Split-Path $srcFull -Leaf)" -ForegroundColor Green
  } finally {
    $srcBmp.Dispose()
  }
} finally {
  $srcImg.Dispose()
}
