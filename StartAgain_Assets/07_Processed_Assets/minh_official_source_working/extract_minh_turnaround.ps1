Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png'
$sourcePath = Join-Path $root '00_Source_References\Minh\minh_official_sprite_board_2026-12-08.png'
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png'
$sourcePath = Join-Path $root '00_Source_References\minh_official_sprite_board_2026-12-08.png'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$outDir = Join-Path $root '03_Character_Sprites\Minh'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$items = @(
  @{ direction='front'; x=51; y=57; w=150; h=253; observed='Front standing view, backpack straps visible' },
  @{ direction='right'; x=225; y=45; w=150; h=265; observed='Right-facing standing view with backpack' },
  @{ direction='back'; x=393; y=45; w=150; h=265; observed='Back standing view with backpack' },
  @{ direction='left'; x=571; y=45; w=150; h=265; observed='Left-facing standing view with backpack' }
)
$manifestPath = Join-Path $root '01_Character_Portraits\Minh\asset_manifest.json'
$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
$newAssets = [System.Collections.Generic.List[object]]::new()
$previews = [System.Collections.Generic.List[object]]::new()
$minThreshold=150; $maxChroma=40

foreach ($item in $items) {
  $w=[int]$item.w; $h=[int]$item.h; $n=$w*$h
  $crop=$source.Clone([System.Drawing.Rectangle]::new([int]$item.x,[int]$item.y,$w,$h),[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $colors=[System.Drawing.Color[]]::new($n); $candidate=[bool[]]::new($n)
  for($y=0;$y -lt $h;$y++){for($x=0;$x -lt $w;$x++){
    $i=$y*$w+$x; $c=$crop.GetPixel($x,$y); $colors[$i]=$c
    $max=[Math]::Max($c.R,[Math]::Max($c.G,$c.B)); $min=[Math]::Min($c.R,[Math]::Min($c.G,$c.B))
    $candidate[$i]=($min -ge $minThreshold -and ($max-$min) -le $maxChroma)
  }}
  $background=[bool[]]::new($n); $queue=[System.Collections.Generic.Queue[int]]::new()
  for($x=0;$x -lt $w;$x++){foreach($edge in @($x,(($h-1)*$w+$x))){if($candidate[$edge] -and -not $background[$edge]){$background[$edge]=$true;$queue.Enqueue($edge)}}}
  for($y=0;$y -lt $h;$y++){foreach($edge in @(($y*$w),($y*$w+$w-1))){if($candidate[$edge] -and -not $background[$edge]){$background[$edge]=$true;$queue.Enqueue($edge)}}}
  while($queue.Count -gt 0){
    $i=$queue.Dequeue();$x=$i%$w;$y=[int][Math]::Floor($i/$w)
    if($x -gt 0){$k=$i-1;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($x -lt $w-1){$k=$i+1;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($y -gt 0){$k=$i-$w;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($y -lt $h-1){$k=$i+$w;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
  }
  $labels=[int[]]::new($n);$sizes=[System.Collections.Generic.List[int]]::new();$componentCount=0
  for($i=0;$i -lt $n;$i++){
    if($background[$i] -or $labels[$i] -ne 0){continue}
    $componentCount++;$size=0;$cq=[System.Collections.Generic.Queue[int]]::new();$labels[$i]=$componentCount;$cq.Enqueue($i)
    while($cq.Count -gt 0){$j=$cq.Dequeue();$size++;$jx=$j%$w;$jy=[int][Math]::Floor($j/$w)
      for($dy=-1;$dy -le 1;$dy++){for($dx=-1;$dx -le 1;$dx++){if($dx -eq 0 -and $dy -eq 0){continue};$nx=$jx+$dx;$ny=$jy+$dy
        if($nx -lt 0 -or $nx -ge $w -or $ny -lt 0 -or $ny -ge $h){continue};$k=$ny*$w+$nx
        if(-not $background[$k] -and $labels[$k] -eq 0){$labels[$k]=$componentCount;$cq.Enqueue($k)}
      }}
    }
    $sizes.Add($size)
  }
  $largestId=0;$largestSize=0;for($i=0;$i -lt $sizes.Count;$i++){if($sizes[$i] -gt $largestSize){$largestSize=$sizes[$i];$largestId=$i+1}}
  $out=[System.Drawing.Bitmap]::new($w,$h,[System.Drawing.Imaging.PixelFormat]::Format32bppArgb);$visible=0;$alphaZero=0
  for($y=0;$y -lt $h;$y++){for($x=0;$x -lt $w;$x++){$i=$y*$w+$x;$c=$colors[$i]
    if($labels[$i] -eq $largestId){$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(255,$c.R,$c.G,$c.B));$visible++}
    else{$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(0,$c.R,$c.G,$c.B));$alphaZero++}
  }}
  $fileName=('character_minh_standing_{0}_official_v01.png' -f $item.direction)
  $outputPath=Join-Path $outDir $fileName
  $out.Save($outputPath,[System.Drawing.Imaging.ImageFormat]::Png)
  $asset=[ordered]@{
    asset_id=('MINH-SPRITE-TURNAROUND-' + $item.direction.ToUpperInvariant())
    asset_name=$fileName
    asset_type='standing turnaround cutout'
    source_file=$sourceRelative
    source_dimensions=@(1536,1024)
    source_region=@{x=$item.x;y=$item.y;width=$w;height=$h}
    output_file=('StartAgain_Assets/03_Character_Sprites/Minh/' + $fileName)
    output_dimensions=@($w,$h)
    transparency='RGBA; binary alpha from perimeter-connected checkerboard segmentation'
    extraction_method='Native-size crop; checkerboard flood fill; largest 8-connected foreground component retained; no resampling or source RGB edits'
    processing_history=@('Cropped the corresponding labeled turnaround view from the user-designated official board','Flood-filled neutral/light checkerboard pixels from crop perimeter (minimum RGB 150; maximum chroma 40)','Retained the largest connected character component; added binary alpha only')
    quality_status='REVIEW'
    known_limitations='The original RGB board has baked checkerboard and a small ground shadow. Review hair, backpack straps, sleeves, shoe edges, and shadow against a checkerboard before production use; crop is intentionally roomy and does not define a runtime pivot.'
    observed_pose=$item.observed
    mask_pixels_retained=$visible
    background_pixels_removed=@($background|Where-Object{$_}).Count
    foreground_component_count=$componentCount
    largest_component_pixels=$largestSize
    transparent_pixels=$alphaZero
  }
  $newAssets.Add([PSCustomObject]$asset)
  $previews.Add([PSCustomObject]@{path=$outputPath;file=$fileName;direction=$item.direction;size=('{0}x{1}' -f $w,$h);region=('x={0}, y={1}, {2}x{3}' -f $item.x,$item.y,$w,$h);visible=$visible;transparent=$alphaZero})
  Write-Output ($fileName + ': retained ' + $visible + ', transparent ' + $alphaZero + ', components ' + $componentCount)
  $crop.Dispose();$out.Dispose()
}

$cols=4;$cellW=300;$cellH=500;$margin=16;$rows=1
$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#46525E'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
$font=[System.Drawing.Font]::new('Arial',15,[System.Drawing.FontStyle]::Bold);$small=[System.Drawing.Font]::new('Arial',12);$white=[System.Drawing.SolidBrush]::new([System.Drawing.Color]::White)
for($i=0;$i -lt $previews.Count;$i++){$p=$previews[$i];$img=[System.Drawing.Bitmap]::new($p.path);$x=$margin+$i*($cellW+$margin);$y=$margin;$scale=[Math]::Min(($cellW-24)/$img.Width,($cellH-130)/$img.Height);$dw=[int]($img.Width*$scale);$dh=[int]($img.Height*$scale);$dx=$x+[int](($cellW-$dw)/2);$dy=$y+15+[int](($cellH-130-$dh)/2);$g.DrawImage($img,[System.Drawing.Rectangle]::new($dx,$dy,$dw,$dh));$g.DrawString($p.direction.ToUpperInvariant(),$font,$white,$x+10,$y+$cellH-108);$g.DrawString('Official source · 1536x1024',$small,$white,$x+10,$y+$cellH-82);$g.DrawString(('Region: '+$p.region),$small,$white,$x+10,$y+$cellH-62);$g.DrawString(('Output: '+$p.size+' · REVIEW'),$small,$white,$x+10,$y+$cellH-42);$img.Dispose()}
$contactPath=Join-Path $root '08_Contact_Sheets\Minh\minh_official_turnaround_cutouts_v01.png';$sheet.Save($contactPath,[System.Drawing.Imaging.ImageFormat]::Png)
$newIds=@($newAssets|ForEach-Object{$_.asset_id})
$manifest.assets=@(@($manifest.assets)|Where-Object{$_.asset_id -notin $newIds})+@($newAssets);$manifest.overall_status='REVIEW';$manifest|ConvertTo-Json -Depth 18|Set-Content -LiteralPath $manifestPath -Encoding UTF8
$font.Dispose();$small.Dispose();$white.Dispose();$g.Dispose();$sheet.Dispose();$source.Dispose()
Write-Output ('Contact sheet: ' + $contactPath)


