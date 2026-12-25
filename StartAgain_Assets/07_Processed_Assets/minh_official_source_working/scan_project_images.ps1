Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$reportDir = Join-Path $projectRoot 'StartAgain_Assets\09_Reports'
$inventoryPath = Join-Path $reportDir 'source_image_inventory.csv'
$supported = @('.png', '.jpg', '.jpeg', '.webp', '.bmp', '.tif', '.tiff')
$files = @(Get-ChildItem -LiteralPath $projectRoot -File -Recurse -Force -ErrorAction SilentlyContinue |
  Where-Object { $_.Extension.ToLowerInvariant() -in $supported -and $_.FullName -notlike (Join-Path $projectRoot '.git') + '\*' } |
  Sort-Object FullName)
$rows = [System.Collections.Generic.List[object]]::new()

foreach ($file in $files) {
  $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
  $width = ''; $height = ''; $format = ''; $colorMode = ''; $alpha = $false; $issueList = [System.Collections.Generic.List[string]]::new()
  try {
    $image = [System.Drawing.Image]::FromFile($file.FullName)
    $width = $image.Width; $height = $image.Height; $format = $image.RawFormat.ToString(); $colorMode = $image.PixelFormat.ToString()
    $alphaFlag = [int][System.Drawing.Imaging.ImageFlags]::HasAlpha
    $alpha = (($image.Flags -band $alphaFlag) -ne 0) -or ($colorMode -match 'Argb|PArgb|Alpha')
    if ($image.Width -lt 32 -or $image.Height -lt 32) { $issueList.Add('Very small source/output (<32 px on one side)') }
    $ratio = [Math]::Round(($image.Width / [double]$image.Height), 4)
    if ($ratio -lt 0.2 -or $ratio -gt 5.0) { $issueList.Add('Extreme aspect ratio; likely strip or banner, inspect before reuse') }
    if ($image.Width -gt 8192 -or $image.Height -gt 8192) { $issueList.Add('Very large image dimension; inspect memory/import settings') }
    $image.Dispose()
  } catch {
    $issueList.Add(('Image metadata read failed: ' + $_.Exception.Message))
    $ratio = ''
  }
  if (-not $alpha) { $issueList.Add('No alpha channel reported by image format/pixel mode') }
  $rows.Add([PSCustomObject]@{
    original_filename = $file.Name
    full_path = $file.FullName
    image_dimensions = if ($width -ne '') { "$width`x$height" } else { '' }
    width = $width
    height = $height
    file_format = $format
    color_mode = $colorMode
    alpha_channel_available = $alpha
    file_size_bytes = $file.Length
    aspect_ratio_w_over_h = $ratio
    sha256 = $hash
    potential_duplicate = ''
    quality_issues = ($issueList -join '; ')
  })
}

$groups = @($rows | Group-Object sha256 | Where-Object Count -gt 1)
foreach ($group in $groups) {
  $paths = @($group.Group | ForEach-Object { $_.full_path }) -join ' | '
  foreach ($row in $group.Group) { $row.potential_duplicate = $paths }
}
$rows | Export-Csv -LiteralPath $inventoryPath -NoTypeInformation -Encoding UTF8
$duplicateDetails = if ($groups.Count -eq 0) { 'No exact duplicate files found within the scanned project directory.' } else {
  ($groups | ForEach-Object { '- SHA-256 `' + $_.Name + '` (' + $_.Count + ' files): ' + (@($_.Group | ForEach-Object { $_.full_path }) -join ', ') }) -join "`n"
}
$alphaCount = @($rows | Where-Object alpha_channel_available).Count
$opaqueCount = $rows.Count - $alphaCount
$formatSummary = ($rows | Group-Object file_format | Sort-Object Name | ForEach-Object { '- ' + $_.Name + ': ' + $_.Count }) -join "`n"
$summaryPath = Join-Path $reportDir 'source_image_inventory_summary.md'
$summary = @"
# Project Image Inventory Summary

- Scanned project root: ``$projectRoot``; `.git` administrative objects were excluded.
- Supported file extensions: PNG, JPG/JPEG, WEBP, BMP, TIF/TIFF.
- Images inventoried: $($rows.Count); alpha-capable by file/pixel metadata: $alphaCount; opaque/no alpha reported: $opaqueCount.
- This scan includes project source art and current ``StartAgain_Assets`` exports. The user-supplied originals at ``D:\download\Bảng sprite pixel art nhân vật Minh.png`` and ``D:\Saved Games\download\Bảng nhân vật pixel art Thu.png``, ``D:\Saved Games\download\Bảng nhân vật pixel Bình — Tài xế giao hàng.png``, ``D:\Saved Games\download\Bảng nhân vật pixel art Cô Hạnh.png``, ``D:\Saved Games\download\Bảng nhân vật pixel art Lâm – NPC-005.png``, and ``D:\Saved Games\download\Bảng thiết kế NPC khách quen pixel art.png``, and ``D:\Saved Games\download\Bảng thiết kế NPC Khách Vãng Lai.png`` are outside the project tree; their metadata and hashes are recorded in the source reference manifest and character extraction manifests.

## Formats

$formatSummary

## Exact duplicate candidates

$duplicateDetails

See ``source_image_inventory.csv`` for per-image paths, dimensions, mode, alpha capability, size, aspect ratio, SHA-256, duplicate candidates, and basic quality flags. Alpha capability does not prove that transparent pixels are present.
"@
Set-Content -LiteralPath $summaryPath -Value $summary -Encoding UTF8
Write-Output ('Inventoried ' + $rows.Count + ' images; exact duplicate groups: ' + $groups.Count)
Write-Output ('CSV: ' + $inventoryPath)
Write-Output ('Summary: ' + $summaryPath)


