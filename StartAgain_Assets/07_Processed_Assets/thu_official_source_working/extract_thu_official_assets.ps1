Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Thu/thu_official_character_board_2026-12-08.png'
$sourcePath = Join-Path $projectRoot ($sourceRelative.Replace('/', '\'))
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$contactDir = Join-Path $root '08_Contact_Sheets\Thu'
$workDir = Join-Path $root '07_Processed_Assets\thu_official_source_working'
$regionDir = Join-Path $workDir 'source_regions'
New-Item -ItemType Directory -Force -Path $regionDir | Out-Null
$manifestAssets = [System.Collections.Generic.List[object]]::new()
$groups = @{}

function Get-SourceCrop([int]$x,[int]$y,[int]$w,[int]$h) {
  return $source.Clone([System.Drawing.Rectangle]::new($x,$y,$w,$h),[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
}

function Export-Cutout($spec) {
  $x=[int]$spec.x; $y=[int]$spec.y; $w=[int]$spec.w; $h=[int]$spec.h; $n=$w*$h
  $crop=Get-SourceCrop $x $y $w $h
  $colors=[System.Drawing.Color[]]::new($n); $candidate=[bool[]]::new($n)
  for($cy=0;$cy -lt $h;$cy++){for($cx=0;$cx -lt $w;$cx++){
    $i=$cy*$w+$cx; $c=$crop.GetPixel($cx,$cy); $colors[$i]=$c
    $max=[Math]::Max($c.R,[Math]::Max($c.G,$c.B)); $min=[Math]::Min($c.R,[Math]::Min($c.G,$c.B))
    $candidate[$i]=($min -ge 150 -and ($max-$min) -le 40)
  }}
  $background=[bool[]]::new($n); $queue=[System.Collections.Generic.Queue[int]]::new()
  for($cx=0;$cx -lt $w;$cx++){
    $top=$cx; if($candidate[$top] -and -not $background[$top]){$background[$top]=$true;$queue.Enqueue($top)}
    if(-not $spec.exclude_bottom){$bottom=($h-1)*$w+$cx;if($candidate[$bottom] -and -not $background[$bottom]){$background[$bottom]=$true;$queue.Enqueue($bottom)}}
  }
  for($cy=0;$cy -lt $h;$cy++){foreach($edge in @(($cy*$w),($cy*$w+$w-1))){if($candidate[$edge] -and -not $background[$edge]){$background[$edge]=$true;$queue.Enqueue($edge)}}}
  while($queue.Count -gt 0){
    $i=$queue.Dequeue(); $cx=$i%$w; $cy=[int][Math]::Floor($i/$w)
    if($cx -gt 0){$k=$i-1;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($cx -lt $w-1){$k=$i+1;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($cy -gt 0){$k=$i-$w;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
    if($cy -lt $h-1){$k=$i+$w;if($candidate[$k] -and -not $background[$k]){$background[$k]=$true;$queue.Enqueue($k)}}
  }
  $labels=[int[]]::new($n); $sizes=[System.Collections.Generic.List[int]]::new(); $componentCount=0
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
  $largestId=0;$largestSize=0;for($i=0;$i -lt $sizes.Count;$i++){if($sizes[$i] -gt $largestSize){$largestSize=$sizes[$i];$largestId=$i+1}}
  $out=[System.Drawing.Bitmap]::new($w,$h,[System.Drawing.Imaging.PixelFormat]::Format32bppArgb);$visible=0;$removed=0
  for($cy=0;$cy -lt $h;$cy++){for($cx=0;$cx -lt $w;$cx++){
    $i=$cy*$w+$cx;$c=$colors[$i]
    $keep=if($spec.keep_all_foreground){(-not $background[$i])}else{$labels[$i] -eq $largestId}
    if($spec.min_component_pixels -and $labels[$i] -gt 0 -and $sizes[$labels[$i]-1] -lt [int]$spec.min_component_pixels){$keep=$false}
    if($spec.ignore_top_rows -and $cy -lt [int]$spec.ignore_top_rows){$keep=$false}
    if($keep){$out.SetPixel($cx,$cy,[System.Drawing.Color]::FromArgb(255,$c.R,$c.G,$c.B));$visible++}else{$out.SetPixel($cx,$cy,[System.Drawing.Color]::FromArgb(0,$c.R,$c.G,$c.B));$removed++}
  }}
  $outPath=Join-Path $projectRoot ($spec.output_dir.Replace('/','\')+'\'+$spec.file)
  New-Item -ItemType Directory -Force -Path (Split-Path $outPath -Parent) | Out-Null
  $out.Save($outPath,[System.Drawing.Imaging.ImageFormat]::Png)
  $regionCopy='source_region_'+$spec.id.ToLowerInvariant()+'.png';$crop.Save((Join-Path $regionDir $regionCopy),[System.Drawing.Imaging.ImageFormat]::Png)
  $asset=[ordered]@{
    asset_id=$spec.id;asset_name=$spec.file;asset_type=$spec.type;source_file=$sourceRelative;source_sha256=$sourceHash;source_dimensions=@(1535,1024)
    source_region=@{x=$x;y=$y;width=$w;height=$h};output_file=($spec.output_dir+'/'+$spec.file);output_dimensions=@($w,$h)
    transparency='RGBA; binary alpha from perimeter-connected checkerboard segmentation'
    extraction_method=if($spec.keep_all_foreground){'Native-size crop; 4-connected perimeter flood removal; all remaining source components kept; RGB unchanged'}else{'Native-size crop; 4-connected perimeter flood removal; largest 8-connected foreground component kept; RGB unchanged'}
    processing_history=@('Cropped exact coordinates from the byte-identical user-designated official source','Removed perimeter-connected neutral/light pixels with minimum RGB 150 and maximum channel chroma 40','Added binary alpha only; no redraw, recolor, inpainting, or resizing')
    quality_status='REVIEW';known_limitations=$spec.limitation;observed_content=$spec.observed
    mask_pixels_retained=$visible;background_pixels_removed=$removed;foreground_component_count=$componentCount;largest_component_pixels=$largestSize
  }
  $manifestAssets.Add([PSCustomObject]$asset)
  if(-not $groups.ContainsKey($spec.group)){$groups[$spec.group]=[System.Collections.Generic.List[object]]::new()}
  $groups[$spec.group].Add([PSCustomObject]@{path=$outPath;file=$spec.file;label=$spec.label;source_region=('x={0}, y={1}, {2}x{3}' -f $x,$y,$w,$h);size=('{0}x{1}' -f $w,$h);group=$spec.group;status='REVIEW'})
  Write-Output ($spec.file+': '+$w+'x'+$h+'; retained '+$visible+'; components '+$componentCount)
  $crop.Dispose();$out.Dispose()
}

function Export-ReferencePanel($spec) {
  $x=[int]$spec.x;$y=[int]$spec.y;$w=[int]$spec.w;$h=[int]$spec.h;$crop=Get-SourceCrop $x $y $w $h
  $outPath=Join-Path $projectRoot ($spec.output_dir.Replace('/','\')+'\'+$spec.file);New-Item -ItemType Directory -Force -Path (Split-Path $outPath -Parent)|Out-Null;$crop.Save($outPath,[System.Drawing.Imaging.ImageFormat]::Png)
  $regionCopy
  $asset=[ordered]@{asset_id=$spec.id;asset_name=$spec.file;asset_type=$spec.type;source_file=$sourceRelative;source_sha256=$sourceHash;source_dimensions=@(1535,1024);source_region=@{x=$x;y=$y;width=$w;height=$h};output_file=($spec.output_dir+'/'+$spec.file);output_dimensions=@($w,$h);transparency='None; opaque RGB source panel retained';extraction_method='Native-size rectangular crop, source pixels retained without segmentation or resampling';processing_history=@('Cropped exact source panel from byte-identical official source');quality_status='REVIEW';known_limitations=$spec.limitation}
  $manifestAssets.Add([PSCustomObject]$asset)
  if(-not $groups.ContainsKey($spec.group)){$groups[$spec.group]=[System.Collections.Generic.List[object]]::new()};$groups[$spec.group].Add([PSCustomObject]@{path=$outPath;file=$spec.file;label=$spec.label;source_region=('x={0}, y={1}, {2}x{3}' -f $x,$y,$w,$h);size=('{0}x{1}' -f $w,$h);group=$spec.group;status='REVIEW'})
  Write-Output ('Reference panel: '+$spec.file+' '+$w+'x'+$h)
  $crop.Dispose()
}

$limitation='The source is opaque RGB with a checkerboard baked into it. Review silhouette and pale details on both light and dark backgrounds before production use.'
$cutouts=@(
  @{id='THU-PORTRAIT-OFFICIAL-01';file='character_thu_bustup_official_v01.png';type='bust-up dialogue portrait';group='portraits';label='Main portrait';output_dir='StartAgain_Assets/01_Character_Portraits/thu_official_v01';x=88;y=616;w=318;h=372;exclude_bottom=$true;keep_all_foreground=$false;observed='Official high-detail three-quarter bust portrait';limitation=($limitation+' Lower torso is clipped by the source panel.')},
  @{id='THU-EXPRESSION-01';file='character_thu_expression_01_neutral_official_v01.png';type='bust-up expression crop';group='portraits';label='01 · Neutral';output_dir='StartAgain_Assets/01_Character_Portraits/thu_official_v01';x=868;y=72;w=176;h=172;exclude_bottom=$true;ignore_top_rows=12;keep_all_foreground=$false;observed='Neutral expression';limitation=($limitation+' The top-left crop clears the overlapping panel-header chrome above the hair.')},
  @{id='THU-EXPRESSION-02';file='character_thu_expression_02_gentle_smile_official_v01.png';type='bust-up expression crop';group='portraits';label='02 · Gentle smile';output_dir='StartAgain_Assets/01_Character_Portraits/thu_official_v01';x=1060;y=72;w=176;h=172;exclude_bottom=$true;keep_all_foreground=$false;observed='Gentle smile';limitation=$limitation},
  @{id='THU-EXPRESSION-03';file='character_thu_expression_03_stern_official_v01.png';type='bust-up expression crop';group='portraits';label='03 · Stern';output_dir='StartAgain_Assets/01_Character_Portraits/thu_official_v01';x=1243;y=72;w=176;h=172;exclude_bottom=$true;keep_all_foreground=$false;observed='Serious gaze and slightly furrowed brow';limitation=$limitation},
  @{id='THU-EXPRESSION-04';file='character_thu_expression_04_concerned_official_v01.png';type='bust-up expression crop';group='portraits';label='04 · Concerned';output_dir='StartAgain_Assets/01_Character_Portraits/thu_official_v01';x=868;y=230;w=176;h=156;exclude_bottom=$true;keep_all_foreground=$false;observed='Open-mouth concerned expression';limitation=$limitation},
  @{id='THU-EXPRESSION-05';file='character_thu_expression_05_serious_official_v01.png';type='bust-up expression crop';group='portraits';label='05 · Serious';output_dir='StartAgain_Assets/01_Character_Portraits/thu_official_v01';x=1060;y=230;w=176;h=156;exclude_bottom=$true;keep_all_foreground=$false;observed='Serious expression';limitation=$limitation},
  @{id='THU-EXPRESSION-06';file='character_thu_expression_06_thoughtful_official_v01.png';type='bust-up expression crop';group='portraits';label='06 · Thoughtful';output_dir='StartAgain_Assets/01_Character_Portraits/thu_official_v01';x=1243;y=230;w=176;h=156;exclude_bottom=$true;keep_all_foreground=$false;observed='Thoughtful chin-resting pose';limitation=$limitation},
  @{id='THU-SPRITE-FRONT';file='character_thu_standing_front_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Front';output_dir='StartAgain_Assets/03_Character_Sprites/thu_official_v01';x=121;y=84;w=120;h=272;exclude_bottom=$false;keep_all_foreground=$false;observed='Front view; apron-free green jacket and shoulder bag straps visible';limitation=$limitation},
  @{id='THU-SPRITE-RIGHT';file='character_thu_standing_right_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Right';output_dir='StartAgain_Assets/03_Character_Sprites/thu_official_v01';x=277;y=84;w=120;h=272;exclude_bottom=$false;keep_all_foreground=$false;observed='Right-facing view with crossbody bag';limitation=$limitation},
  @{id='THU-SPRITE-BACK';file='character_thu_standing_back_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Back';output_dir='StartAgain_Assets/03_Character_Sprites/thu_official_v01';x=440;y=84;w=120;h=272;exclude_bottom=$false;keep_all_foreground=$false;observed='Back view with crossbody strap';limitation=$limitation},
  @{id='THU-SPRITE-LEFT';file='character_thu_standing_left_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Left';output_dir='StartAgain_Assets/03_Character_Sprites/thu_official_v01';x=595;y=84;w=120;h=272;exclude_bottom=$false;keep_all_foreground=$false;observed='Left-facing view with crossbody bag';limitation=$limitation},
  @{id='THU-POSE-01';file='character_thu_pose_01_carrying_produce_official_v01.png';type='additional pose cutout';group='poses';label='Carrying produce';output_dir='StartAgain_Assets/03_Character_Sprites/thu_official_v01';x=1206;y=440;w=106;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Carrying a produce crate';limitation=$limitation},
  @{id='THU-POSE-02';file='character_thu_pose_02_checking_paper_official_v01.png';type='additional pose cutout';group='poses';label='Checking paper';output_dir='StartAgain_Assets/03_Character_Sprites/thu_official_v01';x=1314;y=440;w=106;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Holding and looking at paper';limitation=$limitation},
  @{id='THU-POSE-03';file='character_thu_pose_03_folded_arms_official_v01.png';type='additional pose cutout';group='poses';label='Folded arms';output_dir='StartAgain_Assets/03_Character_Sprites/thu_official_v01';x=1420;y=440;w=96;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Standing with folded arms';limitation=$limitation},
  @{id='THU-PROP-01';file='prop_thu_produce_crate_official_v01.png';type='prop cutout';group='props';label='Produce crate';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/props';x=1219;y=724;w=84;h=70;exclude_bottom=$false;keep_all_foreground=$true;observed='Wooden produce crate with leafy greens';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-PROP-02';file='prop_thu_receipt_official_v01.png';type='prop cutout';group='props';label='Receipt';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/props';x=1308;y=724;w=62;h=72;exclude_bottom=$false;keep_all_foreground=$true;observed='Paper receipt';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-PROP-03';file='prop_thu_ledger_official_v01.png';type='prop cutout';group='props';label='Ledger / book';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/props';x=1380;y=724;w=66;h=72;exclude_bottom=$false;keep_all_foreground=$true;observed='Brown ledger or book';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-PROP-04';file='prop_thu_tote_bag_official_v01.png';type='prop cutout';group='props';label='Tote bag';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/props';x=1449;y=714;w=60;h=82;exclude_bottom=$false;keep_all_foreground=$true;observed='Light canvas tote bag';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-PROP-05';file='prop_thu_leafy_greens_official_v01.png';type='prop cutout';group='props';label='Leafy greens';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/props';x=1218;y=798;w=72;h=70;exclude_bottom=$false;keep_all_foreground=$true;observed='Leafy green vegetable bunch';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-PROP-06';file='prop_thu_tomatoes_official_v01.png';type='prop cutout';group='props';label='Tomatoes';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/props';x=1318;y=802;w=74;h=68;exclude_bottom=$false;keep_all_foreground=$true;observed='Two tomatoes';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-PROP-07';file='prop_thu_cucumbers_official_v01.png';type='prop cutout';group='props';label='Cucumbers';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/props';x=1397;y=802;w=94;h=70;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=4;observed='Several cucumbers';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-VFX-01';file='vfx_thu_dialogue_bubble_official_v01.png';type='VFX icon cutout';group='vfx';label='Dialogue bubble';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/vfx';x=1215;y=925;w=74;h=68;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=4;observed='Speech bubble with ellipsis';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-VFX-02';file='vfx_thu_checkmark_official_v01.png';type='VFX icon cutout';group='vfx';label='Check mark';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/vfx';x=1295;y=925;w=76;h=68;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=4;observed='Green circle with a white check mark';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-VFX-03';file='vfx_thu_question_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Question mark';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/vfx';x=1375;y=925;w=72;h=68;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=4;observed='Blue question mark';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='THU-VFX-04';file='vfx_thu_sparkles_official_v01.png';type='VFX icon cutout';group='vfx';label='Sparkles';output_dir='StartAgain_Assets/05_Scene_Elements/thu_official_v01/vfx';x=1450;y=925;w=66;h=68;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=4;observed='Four golden sparkle marks';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'}
)
foreach($cutout in $cutouts){Export-Cutout $cutout}

$panelSpecs=@(
  @{id='THU-REF-TURNAROUND';file='character_thu_turnaround_reference_v01.png';type='turnaround reference panel';group='panel_turnaround';label='Turnaround panel';output_dir='StartAgain_Assets/03_Character_Sprites/Thu';x=15;y=45;w=755;h=348;limitation='Opaque panel with title/border/labels and baked checkerboard; reference only.'},
  @{id='THU-REF-EXPRESSIONS';file='character_thu_expressions_reference_v01.png';type='expressions reference panel';group='panel_expressions';label='Expressions panel';output_dir='StartAgain_Assets/02_Character_Expressions/Thu';x=786;y=47;w=733;h=346;limitation='Opaque panel with all six supplied expressions and baked checkerboard; reference only.'},
  @{id='THU-REF-PALETTE';file='reference_thu_color_palette_source_panel.png';type='color palette reference panel';group='panel_palette';label='Palette panel';output_dir='StartAgain_Assets/07_Processed_Assets/Thu';x=15;y=404;w=468;h=202;limitation='Opaque source panel. Palette text is also transcribed into a separate JSON record.'},
  @{id='THU-REF-ANIMATION';file='character_thu_animation_rows_reference_v01.png';type='animation examples reference panel';group='panel_animation';label='Animation rows';output_dir='StartAgain_Assets/03_Character_Sprites/Thu';x=492;y=404;w=704;h=594;limitation='Eight rows remain intact; cell bounds, timing, pivots, and runtime frame size are unspecified.'},
  @{id='THU-REF-POSES';file='character_thu_additional_poses_reference_v01.png';type='additional poses reference panel';group='panel_poses';label='Additional poses';output_dir='StartAgain_Assets/03_Character_Sprites/Thu';x=1201;y=404;w=318;h=262;limitation='Three supplied poses remain intact in their labeled panel.'},
  @{id='THU-REF-PROPS';file='prop_thu_items_reference_v01.png';type='props reference panel';group='panel_props';label='Props panel';output_dir='StartAgain_Assets/05_Scene_Elements/Thu';x=1201;y=674;w=318;h=213;limitation='Seven small supplied items remain intact in their labeled panel.'},
  @{id='THU-REF-VFX';file='vfx_thu_effects_reference_v01.png';type='VFX reference panel';group='panel_vfx';label='VFX panel';output_dir='StartAgain_Assets/05_Scene_Elements/Thu';x=1201;y=892;w=318;h=112;limitation='Four small supplied effects remain intact in their labeled panel.'}
)
foreach($panel in $panelSpecs){Export-ReferencePanel $panel}

function New-ContactSheet([string]$group,[string]$file,[string]$title) {
  $items=@($groups[$group]);$cols=if($items.Count -ge 6){3}elseif($items.Count -ge 4){4}else{$items.Count};if($cols -lt 1){return};$rows=[int][Math]::Ceiling($items.Count/[double]$cols)
  $cellW=330;$cellH=360;$margin=14;$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $card=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'));$ink=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'));$titleFont=[System.Drawing.Font]::new('Arial',13,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel);$smallFont=[System.Drawing.Font]::new('Arial',10,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
  for($i=0;$i -lt $items.Count;$i++){$it=$items[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/[double]$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin);$g.FillRectangle($card,$x,$y,$cellW,$cellH);$g.DrawString($it.label,$titleFont,$ink,$x+8,$y+7)
    $img=[System.Drawing.Bitmap]::new($it.path);$availW=$cellW-26;$availH=$cellH-128;$scale=[Math]::Min($availW/$img.Width,$availH/$img.Height);$dw=[Math]::Max(1,[int]($img.Width*$scale));$dh=[Math]::Max(1,[int]($img.Height*$scale));$g.DrawImage($img,[System.Drawing.Rectangle]::new($x+[int](($cellW-$dw)/2),$y+30+[int](($availH-$dh)/2),$dw,$dh));$img.Dispose()
    $g.DrawString(('File: '+$it.file),$smallFont,$ink,$x+8,$y+$cellH-92);$g.DrawString('Source: Bảng nhân vật pixel art Thu.png',$smallFont,$ink,$x+8,$y+$cellH-74);$g.DrawString(('Region: '+$it.source_region+' · source 1535x1024'),$smallFont,$ink,$x+8,$y+$cellH-56);$g.DrawString(('Output: '+$it.size+' · Status: '+$it.status),$smallFont,$ink,$x+8,$y+$cellH-38)
  }
  $sheetPath=Join-Path $contactDir $file;$sheet.Save($sheetPath,[System.Drawing.Imaging.ImageFormat]::Png);$sheet.Dispose();$g.Dispose();$card.Dispose();$ink.Dispose();$titleFont.Dispose();$smallFont.Dispose()
  Write-Output ('Contact sheet: '+$sheetPath)
}

$contactSpecs=@(
  @{group='portraits';file='thu_official_dialogue_portraits_v01.png';title='Thu dialogue portraits'},
  @{group='turnaround';file='thu_official_turnaround_cutouts_v01.png';title='Thu turnaround'},
  @{group='poses';file='thu_official_additional_poses_v01.png';title='Thu additional poses'},
  @{group='props';file='thu_official_props_v01.png';title='Thu props'},
  @{group='vfx';file='thu_official_vfx_v01.png';title='Thu VFX'},
  @{group='panel_turnaround';file='thu_turnaround_reference_v01.png';title='Thu turnaround source panel'},
  @{group='panel_expressions';file='thu_expressions_reference_v01.png';title='Thu expressions source panel'},
  @{group='panel_palette';file='thu_palette_reference_v01.png';title='Thu palette source panel'},
  @{group='panel_animation';file='thu_animation_reference_rows_v01.png';title='Thu animation source rows'},
  @{group='panel_poses';file='thu_additional_poses_reference_v01.png';title='Thu additional poses panel'},
  @{group='panel_props';file='thu_props_reference_v01.png';title='Thu props source panel'},
  @{group='panel_vfx';file='thu_vfx_reference_v01.png';title='Thu VFX source panel'}
)
foreach($cs in $contactSpecs){New-ContactSheet $cs.group $cs.file $cs.title}

# Read swatch-center RGB values and compare against the printed hex labels in the source panel.
$swatches=@(
  @{label='SA-OLIVE';printed='#596B4F';x=64;y=474},@{label='SA-OLIVE-LIGHT';printed='#78886A';x=133;y=474},@{label='SA-OLIVE-DARK';printed='#394B3C';x=205;y=474},
  @{label='SA-LINEN';printed='#E8E0D2';x=280;y=474},@{label='SA-SKIN';printed='#E9B99A';x=356;y=474},@{label='SA-SKIN-SHADOW';printed='#B97962';x=433;y=474},
  @{label='SA-INK';printed='#292522';x=64;y=556},@{label='SA-COCOA';printed='#51443D';x=133;y=556},@{label='SA-CHARCOAL';printed='#34343A';x=205;y=556},
  @{label='SA-LEATHER';printed='#76543B';x=281;y=556},@{label='SA-TERRACOTTA';printed='#B8755F';x=356;y=556},@{label='SA-WARM-TAUPE';printed='#C9A78F';x=433;y=556}
)
foreach($sw in $swatches){$c=$source.GetPixel($sw.x,$sw.y);$sw|Add-Member -NotePropertyName sampled_rgb -NotePropertyValue @($c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName sampled_hex -NotePropertyValue ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName label_matches_sample -NotePropertyValue ($sw.printed -eq ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B));$sw|Add-Member -NotePropertyName interpretation -NotePropertyValue 'Printed source label preserved separately; sampled raster center can differ because the swatch is shaded/softened in the flattened image.'}
$palettePath=Join-Path $workDir 'thu_official_palette_samples.json';$swatches|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $palettePath -Encoding UTF8

$manifestPath=Join-Path $root '01_Character_Portraits\Thu\asset_manifest.json';New-Item -ItemType Directory -Force -Path (Split-Path $manifestPath -Parent)|Out-Null
$contactSheets=@($contactSpecs|ForEach-Object{'StartAgain_Assets/08_Contact_Sheets/Thu/'+$_.file})
<<<<<<< HEAD
$manifest=[ordered]@{manifest_version='1.0';project='Banyan Days';character_id='npc_thu';display_name='Thu';extraction_batch='Official Thu image asset extraction — 2026-12-08';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel art Thu.png';source_sha256=$sourceHash;source_dimensions=@(1535,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_thu_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/thu_official_source_working/thu_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/thu_official_source_working/extract_thu_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';prop_and_vfx_policy='all remaining source components retained to preserve disconnected icon details'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=7;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=7;vfx_icon_cutouts=4;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
=======
$manifest=[ordered]@{manifest_version='1.0';project='START AGAIN';character_id='npc_thu';display_name='Thu';extraction_batch='Official Thu image asset extraction — 2026-12-08';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel art Thu.png';source_sha256=$sourceHash;source_dimensions=@(1535,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_thu_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/thu_official_source_working/thu_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/thu_official_source_working/extract_thu_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';prop_and_vfx_policy='all remaining source components retained to preserve disconnected icon details'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=7;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=7;vfx_icon_cutouts=4;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$manifest|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $manifestPath -Encoding UTF8
$source.Dispose()
Write-Output ('Manifest: '+$manifestPath)
Write-Output ('Palette swatches sampled: '+$swatches.Count+'; printed labels preserved separately from raster samples')
Write-Output ('Assets: '+$manifestAssets.Count+'; contact sheets: '+$contactSpecs.Count)



