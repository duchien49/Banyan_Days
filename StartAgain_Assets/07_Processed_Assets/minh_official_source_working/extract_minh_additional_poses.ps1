Add-Type -AssemblyName System.Drawing
$ErrorActionPreference='Stop'
<<<<<<< HEAD
$projectRoot=(Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName;$root=Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative='StartAgain_Assets/00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png';$source= [System.Drawing.Bitmap]::new((Join-Path $root '00_Source_References\Minh\minh_official_sprite_board_2026-12-08.png'))
=======
$projectRoot='D:\Du_an_Start_Again_devteam\Start_Again';$root=Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative='StartAgain_Assets/00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png';$source= [System.Drawing.Bitmap]::new((Join-Path $root '00_Source_References\minh_official_sprite_board_2026-12-08.png'))
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$outDir=Join-Path $root '03_Character_Sprites\Minh';New-Item -ItemType Directory -Force -Path $outDir|Out-Null
$items=@(
  @{n=1;pose='arms_crossed';x=1223;y=422;w=96;h=150;observed='Standing with arms crossed'},
  @{n=2;pose='wave';x=1321;y=422;w=96;h=150;observed='Standing with one hand raised'},
  @{n=3;pose='hands_in_pockets';x=1419;y=422;w=96;h=150;observed='Standing with hands near pockets'},
  @{n=4;pose='hands_together';x=1223;y=570;w=96;h=140;observed='Standing with hands together'},
  @{n=5;pose='looking_down';x=1321;y=570;w=96;h=140;observed='Standing with downcast head'},
  @{n=6;pose='backpack_view';x=1419;y=570;w=96;h=140;observed='Standing turned away with backpack visible'}
)
$manifestPath=Join-Path $root '01_Character_Portraits\Minh\asset_manifest.json';$manifest=Get-Content $manifestPath -Raw|ConvertFrom-Json
<<<<<<< HEAD
$created=[System.Collections.Generic.List[object]]::new();$previews=[System.Collections.Generic.List[object]]::new();$sourceHash=(Get-FileHash -LiteralPath (Join-Path $root '00_Source_References\Minh\minh_official_sprite_board_2026-12-08.png') -Algorithm SHA256).Hash
=======
$created=[System.Collections.Generic.List[object]]::new();$previews=[System.Collections.Generic.List[object]]::new();$sourceHash=(Get-FileHash -LiteralPath (Join-Path $root '00_Source_References\minh_official_sprite_board_2026-12-08.png') -Algorithm SHA256).Hash
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
foreach($it in $items){
  $w=[int]$it.w;$h=[int]$it.h;$count=$w*$h;$crop=$source.Clone([System.Drawing.Rectangle]::new($it.x,$it.y,$w,$h),[System.Drawing.Imaging.PixelFormat]::Format24bppRgb);$colors=[System.Drawing.Color[]]::new($count);$candidate=[bool[]]::new($count)
  for($y=0;$y -lt $h;$y++){for($x=0;$x -lt $w;$x++){$i=$y*$w+$x;$c=$crop.GetPixel($x,$y);$colors[$i]=$c;$mx=[Math]::Max($c.R,[Math]::Max($c.G,$c.B));$mn=[Math]::Min($c.R,[Math]::Min($c.G,$c.B));$candidate[$i]=($mn -ge 150 -and ($mx-$mn) -le 40)}}
  $bg=[bool[]]::new($count);$q=[System.Collections.Generic.Queue[int]]::new()
  for($x=0;$x -lt $w;$x++){foreach($i in @($x,(($h-1)*$w+$x))){if($candidate[$i] -and -not $bg[$i]){$bg[$i]=$true;$q.Enqueue($i)}}};for($y=0;$y -lt $h;$y++){foreach($i in @(($y*$w),($y*$w+$w-1))){if($candidate[$i] -and -not $bg[$i]){$bg[$i]=$true;$q.Enqueue($i)}}}
  while($q.Count){$i=$q.Dequeue();$x=$i%$w;$y=[int][Math]::Floor($i/$w);foreach($k in @($(if($x -gt 0){$i-1}),$(if($x -lt $w-1){$i+1}),$(if($y -gt 0){$i-$w}),$(if($y -lt $h-1){$i+$w}))){if($null -ne $k -and -not $bg[$k] -and $candidate[$k]){$bg[$k]=$true;$q.Enqueue($k)}}}
  $labels=[int[]]::new($count);$sizes=[System.Collections.Generic.List[int]]::new();$components=0
  for($i=0;$i -lt $count;$i++){if($bg[$i] -or $labels[$i]){continue};$components++;$size=0;$cq=[System.Collections.Generic.Queue[int]]::new();$labels[$i]=$components;$cq.Enqueue($i);while($cq.Count){$j=$cq.Dequeue();$size++;$jx=$j%$w;$jy=[int][Math]::Floor($j/$w);for($dy=-1;$dy -le 1;$dy++){for($dx=-1;$dx -le 1;$dx++){if($dx -eq 0 -and $dy -eq 0){continue};$nx=$jx+$dx;$ny=$jy+$dy;if($nx -lt 0 -or $nx -ge $w -or $ny -lt 0 -or $ny -ge $h){continue};$k=$ny*$w+$nx;if(-not $bg[$k] -and -not $labels[$k]){$labels[$k]=$components;$cq.Enqueue($k)}}}};$sizes.Add($size)}
  $largestId=0;$largestSize=0;for($i=0;$i -lt $sizes.Count;$i++){if($sizes[$i] -gt $largestSize){$largestSize=$sizes[$i];$largestId=$i+1}}
  $out=[System.Drawing.Bitmap]::new($w,$h,[System.Drawing.Imaging.PixelFormat]::Format32bppArgb);$visible=0;for($y=0;$y -lt $h;$y++){for($x=0;$x -lt $w;$x++){$i=$y*$w+$x;$c=$colors[$i];if($labels[$i] -eq $largestId){$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(255,$c.R,$c.G,$c.B));$visible++}else{$out.SetPixel($x,$y,[System.Drawing.Color]::FromArgb(0,$c.R,$c.G,$c.B))}}}
  $file=('character_minh_pose_{0:D2}_{1}_official_v01.png' -f $it.n,$it.pose);$path=Join-Path $outDir $file;$out.Save($path,[System.Drawing.Imaging.ImageFormat]::Png)
  $created.Add([PSCustomObject]@{asset_id=('MINH-POSE-OFFICIAL-{0:D2}' -f $it.n);asset_name=$file;asset_type='additional standing pose cutout';source_file=$sourceRelative;source_dimensions=@(1536,1024);source_region=@{x=$it.x;y=$it.y;width=$w;height=$h};output_file=('StartAgain_Assets/03_Character_Sprites/Minh/'+$file);output_dimensions=@($w,$h);transparency='RGBA; binary alpha from perimeter-connected checkerboard segmentation';extraction_method='Native-size crop; neutral/light checkerboard flood fill; largest 8-connected foreground component retained; source RGB unchanged';processing_history=@('Cropped exact pose region from official user-designated source','Flood-filled perimeter-connected neutral/light checkerboard pixels (minimum RGB 150; maximum chroma 40)','Retained largest foreground component; added binary alpha only');quality_status='REVIEW';known_limitations='Small source pose and baked checkerboard; inspect hair, hands, shoes, and clothing edges on a checkerboard before production use.';observed_pose=$it.observed;source_sha256=$sourceHash;mask_pixels_retained=$visible;largest_component_pixels=$largestSize;foreground_component_count=$components})
  $previews.Add([PSCustomObject]@{path=$path;file=$file;pose=$it.pose;region=('x={0}, y={1}, {2}x{3}' -f $it.x,$it.y,$w,$h);dimensions=('{0}x{1}' -f $w,$h);visible=$visible})
  Write-Output ($file+': retained '+$visible+', foreground components '+$components);$crop.Dispose();$out.Dispose()
}
$newIds=@($created|ForEach-Object{$_.asset_id});$manifest.assets=@(@($manifest.assets)|Where-Object{$_.asset_id -notin $newIds})+@($created);$manifest.overall_status='REVIEW';$manifest|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $manifestPath -Encoding UTF8
$cols=3;$cellW=320;$cellH=390;$margin=16;$rows=2;$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb);$g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#46525E'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$font=[System.Drawing.Font]::new('Arial',14,[System.Drawing.FontStyle]::Bold);$small=[System.Drawing.Font]::new('Arial',11);$white=[System.Drawing.SolidBrush]::new([System.Drawing.Color]::White)
for($i=0;$i -lt $previews.Count;$i++){$p=$previews[$i];$img=[System.Drawing.Bitmap]::new($p.path);$col=$i%$cols;$row=[int][Math]::Floor($i/$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin);$scale=[Math]::Min(($cellW-20)/$img.Width,($cellH-95)/$img.Height);$dw=[int]($img.Width*$scale);$dh=[int]($img.Height*$scale);$g.DrawImage($img,[System.Drawing.Rectangle]::new($x+[int](($cellW-$dw)/2),$y+10,$dw,$dh));$g.DrawString($p.pose,$font,$white,$x+10,$y+$cellH-66);$g.DrawString(('Source official · '+$p.region),$small,$white,$x+10,$y+$cellH-42);$g.DrawString(('Output '+$p.dimensions+' · REVIEW'),$small,$white,$x+10,$y+$cellH-24);$img.Dispose()}
$contact=Join-Path $root '08_Contact_Sheets\Minh\minh_official_additional_poses_v01.png';$sheet.Save($contact,[System.Drawing.Imaging.ImageFormat]::Png);$font.Dispose();$small.Dispose();$white.Dispose();$g.Dispose();$sheet.Dispose();$source.Dispose();Write-Output ('Contact sheet: '+$contact)


