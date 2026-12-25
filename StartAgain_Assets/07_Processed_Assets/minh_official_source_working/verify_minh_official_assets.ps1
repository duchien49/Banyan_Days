Add-Type -AssemblyName System.Drawing
$ErrorActionPreference='Stop'
<<<<<<< HEAD
$projectRoot=(Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName;$root=Join-Path $projectRoot 'StartAgain_Assets'
$manifestPath=Join-Path $root '01_Character_Portraits\Minh\asset_manifest.json';$manifest=Get-Content $manifestPath -Raw|ConvertFrom-Json
$sourcePath=Join-Path $projectRoot ($manifest.source_file.Replace('/','\'));$sourceHash=(Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$originalPath='D:\download\Bảng sprite pixel art nhân vật Minh.png';$originalHash=$(if (Test-Path -LiteralPath $originalPath -PathType Leaf) { (Get-FileHash -LiteralPath $originalPath -Algorithm SHA256).Hash } else { $null })
=======
$projectRoot='D:\Du_an_Start_Again_devteam\Start_Again';$root=Join-Path $projectRoot 'StartAgain_Assets'
$manifestPath=Join-Path $root '01_Character_Portraits\Minh\asset_manifest.json';$manifest=Get-Content $manifestPath -Raw|ConvertFrom-Json
$sourcePath=Join-Path $projectRoot ($manifest.source_file.Replace('/','\'));$sourceHash=(Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$originalPath='D:\download\Bảng sprite pixel art nhân vật Minh.png';$originalHash=(Get-FileHash -LiteralPath $originalPath -Algorithm SHA256).Hash
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$archivedHash=$sourceHash;$source=[System.Drawing.Bitmap]::new($sourcePath);$results=[System.Collections.Generic.List[object]]::new()
foreach($asset in $manifest.assets){
  $outputPath=Join-Path $projectRoot ($asset.output_file.Replace('/','\'));$exists=Test-Path -LiteralPath $outputPath
  $checks=[System.Collections.Generic.List[string]]::new();$dimensionMatch=$false;$alphaMode='missing';$alphaZero=0;$alpha255=0;$alphaOther=0;$visibleRgbMismatch=0;$regionRgbMismatch=0;$outDimensions=''
  if($exists){
    $image=[System.Drawing.Bitmap]::new($outputPath);$outDimensions=('{0}x{1}' -f $image.Width,$image.Height);$dimensionMatch=($image.Width -eq $asset.output_dimensions[0] -and $image.Height -eq $asset.output_dimensions[1])
    $region=$asset.source_region;$regionRgbMismatch=0
    for($y=0;$y -lt [int]$region.height;$y++){for($x=0;$x -lt [int]$region.width;$x++){
      $s=$source.GetPixel(([int]$region.x+$x),([int]$region.y+$y));$o=$image.GetPixel($x,$y)
      if($o.A -eq 0){$alphaZero++;continue};if($o.A -eq 255){$alpha255++}else{$alphaOther++}
      if($o.R -ne $s.R -or $o.G -ne $s.G -or $o.B -ne $s.B){$visibleRgbMismatch++;$regionRgbMismatch++}
    }}
    $alphaMode=if($alphaOther -gt 0){'non-binary'}elseif($alphaZero -gt 0 -and $alpha255 -gt 0){'binary RGBA'}elseif($alphaZero -eq 0 -and $alpha255 -gt 0){'opaque'}else{'unknown'}
    $image.Dispose()
  }
  $contactExists=$true
  $contactPaths=@()
  if($asset.asset_id -eq 'MINH-PORTRAIT-OFFICIAL-01' -or $asset.asset_id -like 'MINH-EXPRESSION-OFFICIAL-*'){$contactPaths+=Join-Path $root '08_Contact_Sheets\Minh\minh_official_dialogue_portraits_v01.png'}
  if($asset.asset_id -like 'MINH-SPRITE-TURNAROUND-*'){$contactPaths+=Join-Path $root '08_Contact_Sheets\Minh\minh_official_turnaround_cutouts_v01.png'}
  if($asset.asset_id -like 'MINH-POSE-OFFICIAL-*'){$contactPaths+=Join-Path $root '08_Contact_Sheets\Minh\minh_official_additional_poses_v01.png'}
  $referenceSheets=@{
    'MINH-REF-TURNAROUND-01'='minh_turnaround_reference_v01.png'
    'MINH-REF-ANIMATION-01'='minh_animation_reference_rows_v01.png'
    'MINH-REF-POSES-01'='minh_additional_poses_reference_v01.png'
    'MINH-REF-PALETTE-01'='minh_palette_reference_v01.png'
    'MINH-REF-PROPS-01'='minh_props_items_reference_v01.png'
    'MINH-REF-VFX-01'='minh_vfx_reference_v01.png'
  }
<<<<<<< HEAD
  if($referenceSheets.ContainsKey($asset.asset_id)){$contactPaths+=Join-Path $root ('08_Contact_Sheets\Minh\'+$referenceSheets[$asset.asset_id])}
=======
  if($referenceSheets.ContainsKey($asset.asset_id)){$contactPaths+=Join-Path $root ('08_Contact_Sheets\'+$referenceSheets[$asset.asset_id])}
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
  if($contactPaths.Count -gt 0){$contactExists=@($contactPaths|Where-Object{Test-Path -LiteralPath $_}).Count -eq $contactPaths.Count}
  $pixelExact=($visibleRgbMismatch -eq 0)
  $ok=$exists -and $dimensionMatch -and $pixelExact -and $contactExists -and ($alphaOther -eq 0)
  $results.Add([PSCustomObject]@{asset_id=$asset.asset_id;asset_name=$asset.asset_name;exists=$exists;expected_dimensions=('{0}x{1}' -f $asset.output_dimensions[0],$asset.output_dimensions[1]);actual_dimensions=$outDimensions;dimension_match=$dimensionMatch;alpha_class=$alphaMode;transparent_pixels=$alphaZero;opaque_pixels=$alpha255;nonbinary_alpha_pixels=$alphaOther;visible_rgb_pixel_mismatches=$visibleRgbMismatch;pixel_exact=$pixelExact;contact_sheet_present=$contactExists;automated_status=if($ok){'PASS — file/structure/source-pixel checks'}else{'FAILED — see check columns'};visual_quality_status=$asset.quality_status})
}
$source.Dispose()
$qcCsv=Join-Path $root '09_Reports\official_minh_extraction_qc.csv';$results|Export-Csv -LiteralPath $qcCsv -NoTypeInformation -Encoding UTF8
$total=$results.Count;$present=@($results|Where-Object exists).Count;$dimensionsOk=@($results|Where-Object dimension_match).Count;$exact=@($results|Where-Object pixel_exact).Count;$binary=@($results|Where-Object nonbinary_alpha_pixels -eq 0).Count;$missingContacts=@($results|Where-Object{-not $_.contact_sheet_present}).Count
<<<<<<< HEAD
Write-Output ('source original hash equals archive: ' + $(if ($null -eq $originalHash) { 'Original unavailable; archive used' } else { $originalHash -eq $archivedHash }))
=======
Write-Output ('source original hash equals archive: ' + ($originalHash -eq $archivedHash))
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
Write-Output ('manifest assets: ' + $total + '; files present: ' + $present + '; dimensions matched: ' + $dimensionsOk + '; visible RGB exact: ' + $exact + '; alpha binary/opaque: ' + $binary + '; missing contact sheets: ' + $missingContacts)
Write-Output ('CSV: ' + $qcCsv)

