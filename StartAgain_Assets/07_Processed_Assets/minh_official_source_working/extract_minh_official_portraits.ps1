Add-Type -AssemblyName System.Drawing
$ErrorActionPreference='Stop'
<<<<<<< HEAD
$projectRoot=(Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot='D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$outputRoot=Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative='StartAgain_Assets/00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png'
$sourcePath=Join-Path $projectRoot ($sourceRelative.Replace('/','\'))
$portraitDir=Join-Path $outputRoot '01_Character_Portraits\Minh'
$expressionDir=Join-Path $outputRoot '02_Character_Expressions\Minh'
$workDir=Join-Path $outputRoot '07_Processed_Assets\minh_official_source_working'
$regionDir=Join-Path $workDir 'source_regions'
$contactDir=Join-Path $outputRoot '08_Contact_Sheets\Minh'
New-Item -ItemType Directory -Force -Path $portraitDir,$expressionDir,$regionDir,$contactDir | Out-Null
$source=[System.Drawing.Bitmap]::new($sourcePath)
$sourceHash=(Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash

# Native-size source regions from the official board. These rectangles contain no resampling.
$regions=@(
  @{x=790;y=45;w=160;h=160;index=1;name='neutral';description='Neutral mouth and forward gaze'},
  @{x=938;y=45;w=160;h=160;index=2;name='smile';description='Small smile'},
  @{x=1118;y=45;w=160;h=160;index=3;name='surprised';description='Raised hand and surprised face'},
  @{x=1314;y=45;w=160;h=160;index=4;name='annoyed';description='Frustrated expression'},
  @{x=790;y=190;w=160;h=160;index=5;name='quiet';description='Downcast, reserved expression'},
  @{x=938;y=190;w=160;h=160;index=6;name='embarrassed';description='Blushing, downcast expression'},
  @{x=1118;y=190;w=160;h=160;index=7;name='questioning';description='Open mouth and raised expression'},
  @{x=1314;y=190;w=160;h=160;index=8;name='shocked';description='Wide eyes and raised hand'}
)
$maskMin=150;$maskMaxChroma=40
$assets=[System.Collections.Generic.List[object]]::new();$contactItems=[System.Collections.Generic.List[object]]::new()

function Export-MaskedCrop($region,$isLargePortrait=$false){
  $w=[int]$region.w;$h=[int]$region.h;$n=$w*$h
  $crop=$source.Clone([System.Drawing.Rectangle]::new([int]$region.x,[int]$region.y,$w,$h),[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $pixels=[System.Drawing.Color[]]::new($n);$candidate=[bool[]]::new($n)
  for($y=0;$y -lt $h;$y++){
    for($x=0;$x -lt $w;$x++){
      $i=$y*$w+$x;$c=$crop.GetPixel($x,$y);$pixels[$i]=$c
      $max=[Math]::Max($c.R,[Math]::Max($c.G,$c.B));$min=[Math]::Min($c.R,[Math]::Min($c.G,$c.B))
      $candidate[$i]=($min -ge $maskMin -and ($max-$min) -le $maskMaxChroma)
    }
  }
  # Flood-fill only neutral/light checkerboard pixels reachable from the source crop's perimeter.
  $background=[bool[]]::new($n);$queue=[System.Collections.Generic.Queue[int]]::new()
  for($x=0;$x -lt $w;$x++){
    $topEdge=$x
    if($candidate[$topEdge] -and -not $background[$topEdge]){$background[$topEdge]=$true;$queue.Enqueue($topEdge)}
    if(-not $isLargePortrait){$bottomEdge=($h-1)*$w+$x;if($candidate[$bottomEdge] -and -not $background[$bottomEdge]){$background[$bottomEdge]=$true;$queue.Enqueue($bottomEdge)}}
  }
  for($y=0;$y -lt $h;$y++){
    foreach($edge in @(($y*$w),($y*$w+$w-1))){if($candidate[$edge] -and -not $background[$edge]){$background[$edge]=$true;$queue.Enqueue($edge)}}
  }
  while($queue.Count -gt 0){
    $i=$queue.Dequeue();$x=$i%$w;$y=[int][Math]::Floor($i/$w)
    if($x -gt 0){$k=$i-1;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($x -lt $w-1){$k=$i+1;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($y -gt 0){$k=$i-$w;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($y -lt $h-1){$k=$i+$w;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
  }
  # Largest connected component keeps the character and discards detached board labels/effect marks.
  $labels=[int[]]::new($n);$sizes=[System.Collections.Generic.List[int]]::new();$componentCount=0
  for($i=0;$i -lt $n;$i++){
    if($background[$i] -or $labels[$i] -ne 0){continue}
    $componentCount++;$size=0;$componentQueue=[System.Collections.Generic.Queue[int]]::new();$labels[$i]=$componentCount;$componentQueue.Enqueue($i)
    while($componentQueue.Count -gt 0){
      $j=$componentQueue.Dequeue();$size++;$jx=$j%$w;$jy=[int][Math]::Floor($j/$w)
      for($dy=-1;$dy -le 1;$dy++){for($dx=-1;$dx -le 1;$dx++){
        if($dx -eq 0 -and $dy -eq 0){continue};$nx=$jx+$dx;$ny=$jy+$dy
        if($nx -lt 0 -or $nx -ge $w -or $ny -lt 0 -or $ny -ge $h){continue}
        $k=$ny*$w+$nx
        if(-not $background[$k] -and $labels[$k] -eq 0){$labels[$k]=$componentCount;$componentQueue.Enqueue($k)}
      }}
    }
    $sizes.Add($size)
  }
  $largestId=0;$largestSize=0
  for($i=0;$i -lt $sizes.Count;$i++){if($sizes[$i] -gt $largestSize){$largestSize=$sizes[$i];$largestId=$i+1}}
  $out=[System.Drawing.Bitmap]::new($w,$h,[System.Drawing.Imaging.PixelFormat]::Format32bppArgb);$visible=0
  for($y=0;$y -lt $h;$y++){for($x=0;$x -lt $w;$x++){
    $i=$y*$w+$x;$c=$pixels[$i]
    if($labels[$i] -eq $largestId){$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(255,$c.R,$c.G,$c.B));$visible++}
    else{$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(0,$c.R,$c.G,$c.B))}
  }}
  $sourceCropName=if($isLargePortrait){'source_region_minh_large_portrait.png'}else{('source_region_expression_{0:D2}.png' -f $region.index)}
  $sourceCropPath=Join-Path $regionDir $sourceCropName;$crop.Save($sourceCropPath,[System.Drawing.Imaging.ImageFormat]::Png)
  $name=if($isLargePortrait){'character_minh_bustup_official_v01.png'}else{('character_minh_expression_{0:D2}_{1}_official_v01.png' -f $region.index,$region.name)}
  $outPath=if($isLargePortrait){Join-Path $portraitDir $name}else{Join-Path $expressionDir $name};$out.Save($outPath,[System.Drawing.Imaging.ImageFormat]::Png)
  $history=@('Read byte-identical archive of user-designated official source','Cropped exact source region without resampling','Flood-filled perimeter-connected pixels with minimum RGB 150 and max-channel chroma 40')
  if($isLargePortrait){$history+='Did not seed the bottom crop edge as background because the source portrait is cropped through the shirt there'}else{$history+='Flood-filled all four crop edges'}
  $history+=@('Kept largest connected character component; no inpainting, redraw, recolor, or pose/expression edits','Added binary alpha only')
  $asset=[ordered]@{
    asset_id=if($isLargePortrait){'MINH-PORTRAIT-OFFICIAL-01'}else{('MINH-EXPRESSION-OFFICIAL-{0:D2}' -f $region.index)}
    asset_name=$name
    asset_type=if($isLargePortrait){'bust-up dialogue portrait'}else{'bust-up expression crop'}
    source_file=$sourceRelative
    source_dimensions=@(1536,1024)
    source_region=@{x=[int]$region.x;y=[int]$region.y;width=$w;height=$h}
    output_file=if($isLargePortrait){'StartAgain_Assets/01_Character_Portraits/Minh/'+$name}else{'StartAgain_Assets/02_Character_Expressions/Minh/'+$name}
    output_dimensions=@($w,$h)
    transparency='RGBA; binary alpha from perimeter-connected checkerboard mask'
    extraction_method='Native-size crop; neutral/light background flood-fill; largest connected character component retained; source RGB unchanged'
    processing_history=$history
    quality_status='REVIEW'
    known_limitations='Source is opaque RGB with a baked checkerboard. Detached source labels/effects are excluded by largest-component selection. Inspect hair, shirt, shoulders, alpha edges, and any effects touching the silhouette before production use.'
    observed_expression=if($isLargePortrait){'Official large three-quarter portrait; lower crop follows source panel'}else{$region.description}
    source_region_working_copy=('StartAgain_Assets/07_Processed_Assets/minh_official_source_working/source_regions/'+$sourceCropName)
    mask_pixels_retained=$visible
    background_pixels_removed=(@($background|Where-Object{$_}).Count)
    foreground_component_count=$componentCount
    largest_component_pixels=$largestSize
    bottom_crop_edge_excluded_from_background_seed=$isLargePortrait
  }
  $assets.Add($asset)
  $contactItems.Add([PSCustomObject]@{path=$outPath;label=$name;sourceRegion=('x{0}, y{1}, {2}x{3}' -f $region.x,$region.y,$w,$h);outputSize=('{0}x{1}' -f $w,$h);status='REVIEW · source mask';large=$isLargePortrait})
  Write-Output ('{0}: {1}x{2}; retained={3}; components={4}' -f $name,$w,$h,$visible,$componentCount)
  $crop.Dispose();$out.Dispose()
}

$large=@{x=55;y=555;w=390;h=442;index=0;name='large_portrait';description='Large source portrait'}
Export-MaskedCrop $large $true
foreach($region in $regions){Export-MaskedCrop $region $false}

$manifest=[ordered]@{
  manifest_version='1.0'
<<<<<<< HEAD
  project='Banyan Days'
=======
  project='START AGAIN'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
  extraction_batch='Official Minh dialogue portraits — 2026-12-08'
  source_file=$sourceRelative
  source_original_path='D:/download/Bảng sprite pixel art nhân vật Minh.png'
  source_sha256=$sourceHash
  source_dimensions=@(1536,1024)
  source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard'
  source_analysis='StartAgain_Assets/09_Reports/official_minh_image_analysis_before_extraction.md'
  contact_sheet='StartAgain_Assets/08_Contact_Sheets/Minh/minh_official_dialogue_portraits_v01.png'
  processing_script='StartAgain_Assets/07_Processed_Assets/minh_official_source_working/extract_minh_official_portraits.ps1'
  segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;connectivity='4-connected background flood; 8-connected foreground component'}
  overall_status='REVIEW'
  assets=@($assets)
}
$manifest | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $portraitDir 'asset_manifest.json') -Encoding UTF8

# Contact sheet previews use nearest-neighbor scaling only; source crops stay unchanged.
$cols=3;$cellW=360;$cellH=430;$margin=12;$rows=[int][Math]::Ceiling($contactItems.Count/$cols)
$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
$card=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'));$ink=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'));$pen=[System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml('#A6A298'),1)
$titleFont=[System.Drawing.Font]::new('Arial',9,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel);$smallFont=[System.Drawing.Font]::new('Arial',9,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
for($i=0;$i -lt $contactItems.Count;$i++){
  $it=$contactItems[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin)
  $g.FillRectangle($card,$x,$y,$cellW,$cellH);$g.DrawRectangle($pen,$x,$y,$cellW-1,$cellH-1)
  $title=$it.label.Replace('_official_v01.png',"`n_official_v01.png");$g.DrawString($title,$titleFont,$ink,[System.Drawing.RectangleF]::new($x+8,$y+5,$cellW-16,24))
  $img=[System.Drawing.Bitmap]::new($it.path);$scale=if($it.large){0.5}else{2.0};$dw=[int]($img.Width*$scale);$dh=[int]($img.Height*$scale);$dx=$x+[int][Math]::Floor(($cellW-$dw)/2);$dy=$y+31+[int][Math]::Floor((320-$dh)/2)
  $g.DrawImage($img,[System.Drawing.Rectangle]::new($dx,$dy,$dw,$dh));$img.Dispose()
  $g.DrawString('Source: official Minh board · 1536x1024',$smallFont,$ink,$x+8,$y+354)
  $g.DrawString(('Region: '+$it.sourceRegion),$smallFont,$ink,$x+8,$y+368)
  $g.DrawString(('Output: '+$it.outputSize),$smallFont,$ink,$x+8,$y+382)
  $g.DrawString(('Status: '+$it.status),$smallFont,$ink,$x+8,$y+396)
}
$contactPath=Join-Path $contactDir 'minh_official_dialogue_portraits_v01.png';$sheet.Save($contactPath,[System.Drawing.Imaging.ImageFormat]::Png)
$titleFont.Dispose();$smallFont.Dispose();$pen.Dispose();$ink.Dispose();$card.Dispose();$g.Dispose();$sheet.Dispose();$source.Dispose()
Write-Output ('Manifest: '+(Join-Path $portraitDir 'asset_manifest.json'))
Write-Output ('Contact sheet: '+$contactPath)



