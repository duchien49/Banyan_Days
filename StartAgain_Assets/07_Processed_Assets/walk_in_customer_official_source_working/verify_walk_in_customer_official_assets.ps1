Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$root = Join-Path $projectRoot 'StartAgain_Assets'
$manifestPath = Join-Path $root '01_Character_Portraits\Walk_In_Customer\asset_manifest.json'
$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
$sourcePath = Join-Path $projectRoot ($manifest.source_file.Replace('/', '\'))
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
<<<<<<< HEAD
$originalHash = $(if (Test-Path -LiteralPath $manifest.source_original_path -PathType Leaf) { (Get-FileHash -LiteralPath $manifest.source_original_path -Algorithm SHA256).Hash } else { $null })
=======
$originalHash = (Get-FileHash -LiteralPath $manifest.source_original_path -Algorithm SHA256).Hash
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$results = [System.Collections.Generic.List[object]]::new()

foreach ($asset in $manifest.assets) {
  $outputPath = Join-Path $projectRoot ($asset.output_file.Replace('/', '\'))
  $exists = Test-Path -LiteralPath $outputPath
  $actual = ''
  $dimensionMatch = $false
  $alphaZero = 0
  $alpha255 = 0
  $alphaOther = 0
  $pixelMismatch = 0
  if ($exists) {
    $image = [System.Drawing.Bitmap]::new($outputPath)
    $actual = '{0}x{1}' -f $image.Width, $image.Height
    $dimensionMatch = ($image.Width -eq [int]$asset.output_dimensions[0] -and $image.Height -eq [int]$asset.output_dimensions[1])
    $region = $asset.source_region
    for ($y = 0; $y -lt [int]$region.height; $y++) {
      for ($x = 0; $x -lt [int]$region.width; $x++) {
        $sourcePixel = $source.GetPixel(([int]$region.x + $x), ([int]$region.y + $y))
        $outputPixel = $image.GetPixel($x, $y)
        if ($outputPixel.A -eq 0) { $alphaZero++; continue }
        if ($outputPixel.A -eq 255) { $alpha255++ } else { $alphaOther++ }
        if ($sourcePixel.R -ne $outputPixel.R -or $sourcePixel.G -ne $outputPixel.G -or $sourcePixel.B -ne $outputPixel.B) { $pixelMismatch++ }
      }
    }
    $image.Dispose()
  }
  $pixelExact = ($pixelMismatch -eq 0)
  $ok = $exists -and $dimensionMatch -and $pixelExact -and ($alphaOther -eq 0)
  $results.Add([PSCustomObject]@{
    asset_id = $asset.asset_id
    asset_name = $asset.asset_name
    exists = $exists
    expected_dimensions = ('{0}x{1}' -f $asset.output_dimensions[0], $asset.output_dimensions[1])
    actual_dimensions = $actual
    dimension_match = $dimensionMatch
    alpha_zero_pixels = $alphaZero
    alpha_opaque_pixels = $alpha255
    nonbinary_alpha_pixels = $alphaOther
    visible_rgb_mismatches = $pixelMismatch
    visible_source_rgb_exact = $pixelExact
    automated_status = if ($ok) { 'PASS — file/structure/source-pixel checks' } else { 'FAILED — inspect check columns' }
    visual_quality_status = $asset.quality_status
  })
}
$source.Dispose()

$contactResults = foreach ($sheet in $manifest.contact_sheets) {
  [PSCustomObject]@{ contact_sheet = $sheet; exists = Test-Path -LiteralPath (Join-Path $projectRoot $sheet.Replace('/', '\')) }
}
$qcCsv = Join-Path $root '09_Reports\official_walk_in_customer_extraction_qc.csv'
$results | Export-Csv -LiteralPath $qcCsv -NoTypeInformation -Encoding UTF8
$total = $results.Count
$passed = @($results | Where-Object automated_status -like 'PASS*').Count
$dimensions = @($results | Where-Object dimension_match).Count
$missingSheets = @($contactResults | Where-Object { -not $_.exists }).Count
<<<<<<< HEAD
Write-Output ('Original source and archive hash equal: ' + $(if ($null -eq $originalHash) { 'Original unavailable; archive used' } else { $sourceHash -eq $originalHash }))
=======
Write-Output ('Original source and archive hash equal: ' + ($sourceHash -eq $originalHash))
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
Write-Output ('Manifest assets: ' + $total + '; automated checks passed: ' + $passed + '; dimensions matched: ' + $dimensions + '; contact sheets present: ' + ($manifest.contact_sheets.Count - $missingSheets) + '/' + $manifest.contact_sheets.Count)
Write-Output ('QC CSV: ' + $qcCsv)



