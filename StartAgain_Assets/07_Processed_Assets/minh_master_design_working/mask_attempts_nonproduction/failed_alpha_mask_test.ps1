Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'

<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.Parent.FullName
$sourceRelative = 'assets/characters/player/concept/minh_master_design.png'
$sourcePath = Join-Path $projectRoot ($sourceRelative.Replace('/', '\'))
if (-not (Test-Path -LiteralPath $sourcePath -PathType Leaf)) { throw "Legacy source unavailable: $sourcePath. This historical extraction requires its original board." }
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
$sourceRelative = 'assets/characters/player/concept/minh_master_design.png'
$sourcePath = Join-Path $projectRoot ($sourceRelative.Replace('/', '\'))
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$outputRoot = Join-Path $projectRoot 'StartAgain_Assets'
$portraitDir = Join-Path $outputRoot '07_Processed_Assets\minh_master_design_working\mask_attempts_nonproduction'
$workDir = Join-Path $outputRoot '07_Processed_Assets\minh_master_design_working'
$regionDir = Join-Path $workDir 'source_regions'
$contactDir = $portraitDir
New-Item -ItemType Directory -Force -Path $portraitDir,$regionDir | Out-Null

$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$regions = @(
  @{x=794;y=208;w=112;h=160;name='neutral';index=1;description='Relaxed eyes and closed mouth'},
  @{x=902;y=208;w=112;h=160;name='smiling_closed_eyes';index=2;description='Closed smiling eyes and open smile'},
  @{x=1010;y=208;w=112;h=160;name='surprised';index=3;description='Raised eyes and small open mouth'},
  @{x=1118;y=208;w=112;h=160;name='annoyed';index=4;description='Angled brows and tense mouth'},
  @{x=794;y=356;w=112;h=160;name='neutral_wide_eyes';index=5;description='Open eyes and closed mouth'},
  @{x=902;y=356;w=112;h=160;name='curious_open_mouth';index=6;description='Raised brow and open mouth'},
  @{x=1010;y=356;w=112;h=160;name='eyes_closed';index=7;description='Closed eyes and small mouth'},
  @{x=1118;y=356;w=112;h=160;name='shocked_wide_eyes';index=8;description='Wide eyes and open mouth'}
)
$manifestAssets = [System.Collections.Generic.List[object]]::new()
$contactItems = [System.Collections.Generic.List[object]]::new()

foreach ($region in $regions) {
  $w=[int]$region.w; $h=[int]$region.h; $n=$w*$h
  $pixels=[System.Drawing.Color[]]::new($n)
  for($y=0;$y -lt $h;$y++){
    for($x=0;$x -lt $w;$x++){
      $pixels[$y*$w+$x]=$source.GetPixel([int]$region.x+$x,[int]$region.y+$y)
    }
  }
  # Use the upper strip as the paper sample; four corners can include character or board symbols.
  $sampleR=[System.Collections.Generic.List[int]]::new();$sampleG=[System.Collections.Generic.List[int]]::new();$sampleB=[System.Collections.Generic.List[int]]::new()
  for($sy=0;$sy -lt 8;$sy++){for($sx=0;$sx -lt $w;$sx++){$c=$pixels[$sy*$w+$sx];$sampleR.Add([int]$c.R);$sampleG.Add([int]$c.G);$sampleB.Add([int]$c.B)}}
  $sortedR=@($sampleR | Sort-Object);$sortedG=@($sampleG | Sort-Object);$sortedB=@($sampleB | Sort-Object);$mid=[int][Math]::Floor($sampleR.Count/2)
  $baseR=[int]$sortedR[$mid];$baseG=[int]$sortedG[$mid];$baseB=[int]$sortedB[$mid]
  $candidate=[bool[]]::new($n)
  for($i=0;$i -lt $n;$i++){
    $c=$pixels[$i]
    $candidate[$i]=([Math]::Max([Math]::Abs($c.R-$baseR),[Math]::Max([Math]::Abs($c.G-$baseG),[Math]::Abs($c.B-$baseB))) -le 10)
  }
  # Flood-fill only background-colored pixels reachable from the crop perimeter.
  $background=[bool[]]::new($n)
  $queue=[System.Collections.Generic.Queue[int]]::new()
  for($x=0;$x -lt $w;$x++){
    foreach($edge in @($x,(($h-1)*$w+$x))){if($candidate[$edge] -and -not $background[$edge]){$background[$edge]=$true;$queue.Enqueue($edge)}}
  }
  for($y=0;$y -lt $h;$y++){
    foreach($edge in @(($y*$w),($y*$w+$w-1))){if($candidate[$edge] -and -not $background[$edge]){$background[$edge]=$true;$queue.Enqueue($edge)}}
  }
  while($queue.Count -gt 0){
    $i=$queue.Dequeue();$x=$i%$w;$y=[int][Math]::Floor($i/$w)
    $neighbors=[System.Collections.Generic.List[int]]::new()
    if($x -gt 0){$neighbors.Add($i-1)};if($x -lt $w-1){$neighbors.Add($i+1)}
    if($y -gt 0){$neighbors.Add($i-$w)};if($y -lt $h-1){$neighbors.Add($i+$w)}
    foreach($q in $neighbors){if($candidate[$q] -and -not $background[$q]){$background[$q]=$true;$queue.Enqueue($q)}}
  }
  # Label foreground components so detached emotion marks are not mistaken for character pixels.
  $labels=[int[]]::new($n);$componentSizes=[System.Collections.Generic.List[int]]::new();$componentId=0
  for($i=0;$i -lt $n;$i++){
    if($background[$i] -or $labels[$i] -ne 0){continue}
    $componentId++;$size=0;$componentQueue=[System.Collections.Generic.Queue[int]]::new();$componentQueue.Enqueue($i);$labels[$i]=$componentId
    while($componentQueue.Count -gt 0){
      $j=$componentQueue.Dequeue();$size++;$jx=$j%$w;$jy=[int][Math]::Floor($j/$w)
      for($dy=-1;$dy -le 1;$dy++){
        for($dx=-1;$dx -le 1;$dx++){
          if($dx -eq 0 -and $dy -eq 0){continue};$nx=$jx+$dx;$ny=$jy+$dy
          if($nx -lt 0 -or $nx -ge $w -or $ny -lt 0 -or $ny -ge $h){continue}
          $k=$ny*$w+$nx
          if(-not $background[$k] -and $labels[$k] -eq 0){$labels[$k]=$componentId;$componentQueue.Enqueue($k)}
        }
      }
    }
    $componentSizes.Add($size)
  }
  $largestId=0;$largestSize=0
  for($i=0;$i -lt $componentSizes.Count;$i++){if($componentSizes[$i] -gt $largestSize){$largestSize=$componentSizes[$i];$largestId=$i+1}}
  $raw=[System.Drawing.Bitmap]::new($w,$h,[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $out=[System.Drawing.Bitmap]::new($w,$h,[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $visible=0
  for($y=0;$y -lt $h;$y++){
    for($x=0;$x -lt $w;$x++){
      $i=$y*$w+$x;$c=$pixels[$i]
      $raw.SetPixel($x,$y,$c)
      if($labels[$i] -eq $largestId){$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(255,$c.R,$c.G,$c.B));$visible++}
      else{$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(0,$c.R,$c.G,$c.B))}
    }
  }
  $baseName=('character_minh_bustup_expression_{0:D2}_{1}.png' -f $region.index,$region.name)
  $outPath=Join-Path $portraitDir $baseName
  $out.Save($outPath,[System.Drawing.Imaging.ImageFormat]::Png)
  $asset=[ordered]@{
    asset_id=('MINH-BUST-{0:D2}' -f $region.index)
    asset_name=$baseName
    asset_type='bust-up expression crop'
    source_file=$sourceRelative
    source_dimensions=@(1254,1254)
    source_region=@{x=[int]$region.x;y=[int]$region.y;width=$w;height=$h}
    output_file=('StartAgain_Assets/07_Processed_Assets/minh_master_design_working/mask_attempts_nonproduction/'+$baseName)
    output_dimensions=@($w,$h)
    transparency='RGBA; background mask derived from source RGB, no resampling'
    extraction_method='Native-size rectangular crop; perimeter-connected background segmentation; largest connected component retained; source RGB values preserved'
    processing_history=@('Read canonical flattened source PNG','Cropped source region at native scale','Flood-filled perimeter-connected paper background within max-channel RGB tolerance 10','Retained the largest connected component without hand-editing source-colored pixels','Added binary alpha only; no redraw, inpainting, color change, or resize')
    quality_status='REVIEW'
    known_limitations='Source board is flattened RGB. Some emotion-mark pixels touch or overlap hair and remain visible; removing them would damage source pixels. Segmentation can remove pale edge pixels or retain enclosed background.'
    observed_expression=$region.description
    segmentation_pixels_retained=$visible
    component_count=$componentId
    largest_component_pixels=$largestSize
  }
  $manifestAssets.Add($asset)
  $contactItems.Add([PSCustomObject]@{path=$outPath;label=$baseName;sourceRegion=('x{0}, y{1}, {2}x{3}' -f $region.x,$region.y,$w,$h);outSize=('{0}x{1}' -f $w,$h);status='REVIEW · crop + mask';kind='transparent'})
  $raw.Dispose();$out.Dispose()
  Write-Output ('{0}: {1} components; kept {2} pixels of {3}' -f $baseName,$componentId,$largestSize,$n)
}

# Preserve the larger Minh portrait as an explicitly opaque composite crop; no background is fabricated or removed.
$compositeRect=[System.Drawing.Rectangle]::new(18,736,354,480)
$composite=$source.Clone($compositeRect,[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
$compositeName='character_minh_halfbody_composite_crop.png'
$compositePath=Join-Path $portraitDir $compositeName
$composite.Save($compositePath,[System.Drawing.Imaging.ImageFormat]::Png)
$manifestAssets.Add([ordered]@{
  asset_id='MINH-BUST-COMPOSITE'
  asset_name=$compositeName
  asset_type='half-body composite crop'
  source_file=$sourceRelative
  source_dimensions=@(1254,1254)
  source_region=@{x=18;y=736;width=354;height=480}
  output_file=('StartAgain_Assets/07_Processed_Assets/minh_master_design_working/mask_attempts_nonproduction/'+$compositeName)
  output_dimensions=@(354,480)
  transparency='Opaque RGB; original environment retained'
  extraction_method='Native-size rectangular crop only'
  processing_history=@('Read canonical flattened source PNG','Cropped portrait and its existing village background','No mask, redraw, inpainting, color change, or resize')
  quality_status='REVIEW'
  known_limitations='The portrait is embedded over the village background and its torso is cut by the source composition; this is not a transparent standalone character.'
  observed_expression='Source artwork expression preserved as shown'
})
$contactItems.Add([PSCustomObject]@{path=$compositePath;label=$compositeName;sourceRegion='x18, y736, 354x480';outSize='354x480';status='REVIEW · opaque composite';kind='composite'})
$composite.Dispose()

$manifest=[ordered]@{
  manifest_version='1.0'
  project='START AGAIN'
  extraction_batch='Minh source portraits — 2026-12-08'
  analysis_report='StartAgain_Assets/09_Reports/asset_analysis_before_extraction.md'
  source_file=$sourceRelative
  source_sha256=$sourceHash
  source_dimensions=@(1254,1254)
  source_is_opaque_rgb=$true
  assets=@($manifestAssets)
}
$manifestPath=Join-Path $portraitDir 'asset_manifest.json'
$manifest | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $manifestPath -Encoding UTF8

# Contact sheet: native source images are unchanged; portraits are displayed at exact 2x nearest-neighbor for review only.
$cols=3;$cellW=360;$cellH=432;$margin=12;$rows=[int][Math]::Ceiling($contactItems.Count/$cols)
$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
$cardBrush=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'))
$inkBrush=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'))
$pen=[System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml('#A6A298'),1)
$titleFont=[System.Drawing.Font]::new('Arial',11,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
$smallFont=[System.Drawing.Font]::new('Arial',9,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
for($i=0;$i -lt $contactItems.Count;$i++){
  $item=$contactItems[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin)
  $g.FillRectangle($cardBrush,$x,$y,$cellW,$cellH);$g.DrawRectangle($pen,$x,$y,$cellW-1,$cellH-1)
  $g.DrawString($item.label,$titleFont,$inkBrush,$x+8,$y+7)
  $img=[System.Drawing.Bitmap]::new($item.path)
  if($item.kind -eq 'transparent'){$dw=$img.Width*2;$dh=$img.Height*2}
  else{$dw=[int][Math]::Floor($img.Width/2);$dh=[int][Math]::Floor($img.Height/2)}
  $dx=$x+[int][Math]::Floor(($cellW-$dw)/2);$dy=$y+30+[int][Math]::Floor((320-$dh)/2)
  $g.DrawImage($img,[System.Drawing.Rectangle]::new($dx,$dy,$dw,$dh));$img.Dispose()
  $g.DrawString(('Source: minh_master_design.png · 1254x1254'),$smallFont,$inkBrush,$x+8,$y+354)
  $g.DrawString(('Region: '+$item.sourceRegion),$smallFont,$inkBrush,$x+8,$y+368)
  $g.DrawString(('Output: '+$item.outSize),$smallFont,$inkBrush,$x+8,$y+382)
  $g.DrawString(('Status: '+$item.status),$smallFont,$inkBrush,$x+8,$y+396)
}
$contactPath=Join-Path $contactDir 'character_minh_bustup_expressions_contact_sheet.png'
$sheet.Save($contactPath,[System.Drawing.Imaging.ImageFormat]::Png)
$titleFont.Dispose();$smallFont.Dispose();$inkBrush.Dispose();$cardBrush.Dispose();$pen.Dispose();$g.Dispose();$sheet.Dispose();$source.Dispose()

$refManifest=[ordered]@{
  source_references=@(@{path=$sourceRelative;sha256=$sourceHash;dimensions=@(1254,1254);note='Canonical Minh source; original file remains in assets/ unchanged.'})
  inventory='StartAgain_Assets/09_Reports/source_image_inventory.csv'
  processing_script='StartAgain_Assets/07_Processed_Assets/minh_master_design_working/extract_minh_source_portraits.ps1'
}
$refManifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $portraitDir 'source_reference_manifest_failed_mask.json') -Encoding UTF8
Write-Output ('Wrote manifest: '+$manifestPath)
Write-Output ('Wrote contact sheet: '+$contactPath)

