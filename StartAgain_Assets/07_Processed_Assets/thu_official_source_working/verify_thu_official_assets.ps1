Add-Type -AssemblyName System.Drawing
$ErrorActionPreference='Stop'
<<<<<<< HEAD
$projectRoot=(Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName;$root=Join-Path $projectRoot 'StartAgain_Assets'
$manifestPath=Join-Path $root '01_Character_Portraits\Thu\asset_manifest.json';$manifest=Get-Content $manifestPath -Raw|ConvertFrom-Json
$sourcePath=Join-Path $projectRoot ($manifest.source_file.Replace('/','\'));$source=[System.Drawing.Bitmap]::new($sourcePath)
$sourceHash=(Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash;$originalHash=$(if (Test-Path -LiteralPath $manifest.source_original_path -PathType Leaf) { (Get-FileHash -LiteralPath $manifest.source_original_path -Algorithm SHA256).Hash } else { $null })
=======
$projectRoot='D:\Du_an_Start_Again_devteam\Start_Again';$root=Join-Path $projectRoot 'StartAgain_Assets'
$manifestPath=Join-Path $root '01_Character_Portraits\Thu\asset_manifest.json';$manifest=Get-Content $manifestPath -Raw|ConvertFrom-Json
$sourcePath=Join-Path $projectRoot ($manifest.source_file.Replace('/','\'));$source=[System.Drawing.Bitmap]::new($sourcePath)
$sourceHash=(Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash;$originalHash=(Get-FileHash -LiteralPath $manifest.source_original_path -Algorithm SHA256).Hash
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$contacts=@{
  'THU-PORTRAIT-OFFICIAL-01'='thu_official_dialogue_portraits_v01.png'
  'THU-EXPRESSION-01'='thu_official_dialogue_portraits_v01.png';'THU-EXPRESSION-02'='thu_official_dialogue_portraits_v01.png';'THU-EXPRESSION-03'='thu_official_dialogue_portraits_v01.png'
  'THU-EXPRESSION-04'='thu_official_dialogue_portraits_v01.png';'THU-EXPRESSION-05'='thu_official_dialogue_portraits_v01.png';'THU-EXPRESSION-06'='thu_official_dialogue_portraits_v01.png'
  'THU-SPRITE-FRONT'='thu_official_turnaround_cutouts_v01.png';'THU-SPRITE-RIGHT'='thu_official_turnaround_cutouts_v01.png';'THU-SPRITE-BACK'='thu_official_turnaround_cutouts_v01.png';'THU-SPRITE-LEFT'='thu_official_turnaround_cutouts_v01.png'
  'THU-POSE-01'='thu_official_additional_poses_v01.png';'THU-POSE-02'='thu_official_additional_poses_v01.png';'THU-POSE-03'='thu_official_additional_poses_v01.png'
  'THU-PROP-01'='thu_official_props_v01.png';'THU-PROP-02'='thu_official_props_v01.png';'THU-PROP-03'='thu_official_props_v01.png';'THU-PROP-04'='thu_official_props_v01.png';'THU-PROP-05'='thu_official_props_v01.png';'THU-PROP-06'='thu_official_props_v01.png';'THU-PROP-07'='thu_official_props_v01.png'
  'THU-VFX-01'='thu_official_vfx_v01.png';'THU-VFX-02'='thu_official_vfx_v01.png';'THU-VFX-03'='thu_official_vfx_v01.png';'THU-VFX-04'='thu_official_vfx_v01.png'
  'THU-REF-TURNAROUND'='thu_turnaround_reference_v01.png';'THU-REF-EXPRESSIONS'='thu_expressions_reference_v01.png';'THU-REF-PALETTE'='thu_palette_reference_v01.png'
  'THU-REF-ANIMATION'='thu_animation_reference_rows_v01.png';'THU-REF-POSES'='thu_additional_poses_reference_v01.png';'THU-REF-PROPS'='thu_props_reference_v01.png';'THU-REF-VFX'='thu_vfx_reference_v01.png'
}
$results=[System.Collections.Generic.List[object]]::new()
foreach($asset in $manifest.assets){
  $outputPath=Join-Path $projectRoot ($asset.output_file.Replace('/','\'));$exists=Test-Path -LiteralPath $outputPath;$actual='';$alphaZero=0;$alpha255=0;$alphaOther=0;$mismatch=0;$dimensionMatch=$false
  if($exists){$image=[System.Drawing.Bitmap]::new($outputPath);$actual=('{0}x{1}' -f $image.Width,$image.Height);$dimensionMatch=($image.Width -eq [int]$asset.output_dimensions[0] -and $image.Height -eq [int]$asset.output_dimensions[1]);$r=$asset.source_region
    for($y=0;$y -lt [int]$r.height;$y++){for($x=0;$x -lt [int]$r.width;$x++){$s=$source.GetPixel(([int]$r.x+$x),([int]$r.y+$y));$o=$image.GetPixel($x,$y);if($o.A -eq 0){$alphaZero++;continue};if($o.A -eq 255){$alpha255++}else{$alphaOther++};if($s.R -ne $o.R -or $s.G -ne $o.G -or $s.B -ne $o.B){$mismatch++}}};$image.Dispose()
  }
  $contactPath=Join-Path $root ('08_Contact_Sheets\'+$contacts[$asset.asset_id]);$contactExists=Test-Path -LiteralPath $contactPath
  $alphaClass=if($alphaOther){'non-binary'}elseif($alphaZero){'binary RGBA'}else{'opaque RGB'}
  $ok=$exists -and $dimensionMatch -and ($mismatch -eq 0) -and ($alphaOther -eq 0) -and $contactExists
  $results.Add([PSCustomObject]@{asset_id=$asset.asset_id;asset_name=$asset.asset_name;exists=$exists;expected_dimensions=('{0}x{1}' -f $asset.output_dimensions[0],$asset.output_dimensions[1]);actual_dimensions=$actual;dimension_match=$dimensionMatch;alpha_class=$alphaClass;transparent_pixels=$alphaZero;opaque_pixels=$alpha255;nonbinary_alpha_pixels=$alphaOther;visible_rgb_pixel_mismatches=$mismatch;visible_source_pixels_match=($mismatch -eq 0);contact_sheet_present=$contactExists;automated_status=if($ok){'PASS — file/structure/source-pixel checks'}else{'FAILED — inspect check columns'};visual_quality_status=$asset.quality_status})
}
$source.Dispose()
$qcCsv=Join-Path $root '09_Reports\official_thu_extraction_qc.csv';$results|Export-Csv -LiteralPath $qcCsv -NoTypeInformation -Encoding UTF8
$palette=Get-Content (Join-Path $projectRoot $manifest.palette_samples.Replace('/','\')) -Raw|ConvertFrom-Json
$contactCount=@($manifest.contact_sheets|Where-Object{Test-Path -LiteralPath (Join-Path $projectRoot $_.Replace('/','\'))}).Count
$total=$results.Count;$present=@($results|Where-Object exists).Count;$dims=@($results|Where-Object dimension_match).Count;$exact=@($results|Where-Object visible_source_pixels_match).Count;$binary=@($results|Where-Object nonbinary_alpha_pixels -eq 0).Count
<<<<<<< HEAD
Write-Output ('Original source and archive hash equal: '+$(if ($null -eq $originalHash) { 'Original unavailable; archive used' } else { $sourceHash -eq $originalHash }))
=======
Write-Output ('Original source and archive hash equal: '+($sourceHash -eq $originalHash))
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
Write-Output ('Manifest entries: '+$total+'; files: '+$present+'; dimensions: '+$dims+'; visible source RGB exact: '+$exact+'; alpha binary/opaque: '+$binary)
Write-Output ('Contact sheets present: '+$contactCount+'/'+$manifest.contact_sheets.Count+'; palette swatches recorded: '+$palette.Count)
Write-Output ('QC CSV: '+$qcCsv)
