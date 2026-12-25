Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Binh/binh_official_delivery_board_2026-12-08.png'
$sourcePath = Join-Path $projectRoot ($sourceRelative.Replace('/', '\'))
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$contactDir = Join-Path $root '08_Contact_Sheets\Binh'
$workDir = Join-Path $root '07_Processed_Assets\binh_official_source_working'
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
    asset_id=$spec.id;asset_name=$spec.file;asset_type=$spec.type;source_file=$sourceRelative;source_sha256=$sourceHash;source_dimensions=@(1536,1024)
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
  $asset=[ordered]@{asset_id=$spec.id;asset_name=$spec.file;asset_type=$spec.type;source_file=$sourceRelative;source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_region=@{x=$x;y=$y;width=$w;height=$h};output_file=($spec.output_dir+'/'+$spec.file);output_dimensions=@($w,$h);transparency='None; opaque RGB source panel retained';extraction_method='Native-size rectangular crop, source pixels retained without segmentation or resampling';processing_history=@('Cropped exact source panel from byte-identical official source');quality_status='REVIEW';known_limitations=$spec.limitation}
  $manifestAssets.Add([PSCustomObject]$asset)
  if(-not $groups.ContainsKey($spec.group)){$groups[$spec.group]=[System.Collections.Generic.List[object]]::new()};$groups[$spec.group].Add([PSCustomObject]@{path=$outPath;file=$spec.file;label=$spec.label;source_region=('x={0}, y={1}, {2}x{3}' -f $x,$y,$w,$h);size=('{0}x{1}' -f $w,$h);group=$spec.group;status='REVIEW'})
  Write-Output ('Reference panel: '+$spec.file+' '+$w+'x'+$h)
  $crop.Dispose()
}

$limitation='The source is opaque RGB with a checkerboard baked into it. Review silhouette and pale details on both light and dark backgrounds before production use.'
$cutouts=@(
  @{id='BINH-PORTRAIT-OFFICIAL-01';file='character_binh_bustup_official_v01.png';type='bust-up dialogue portrait';group='portraits';label='Main portrait';output_dir='StartAgain_Assets/01_Character_Portraits/Binh';x=54;y=620;w=354;h=376;exclude_bottom=$true;keep_all_foreground=$false;observed='Official three-quarter bust portrait with a serious expression';limitation=($limitation+' The lower torso is clipped by the source panel.')},
  @{id='BINH-EXPRESSION-01';file='character_binh_expression_01_solemn_official_v01.png';type='bust-up expression portrait';group='portraits';label='01 · Solemn';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=816;y=70;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Solemn, restrained expression';limitation=$limitation},
  @{id='BINH-EXPRESSION-02';file='character_binh_expression_02_serious_official_v01.png';type='bust-up expression portrait';group='portraits';label='02 · Serious';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=992;y=70;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Serious expression with lowered gaze';limitation=$limitation},
  @{id='BINH-EXPRESSION-03';file='character_binh_expression_03_speaking_official_v01.png';type='bust-up expression portrait';group='portraits';label='03 · Speaking';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=1168;y=70;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Open-mouth speaking expression';limitation=$limitation},
  @{id='BINH-EXPRESSION-04';file='character_binh_expression_04_smiling_official_v01.png';type='bust-up expression portrait';group='portraits';label='04 · Smiling';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=1344;y=70;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Closed-eye smile';limitation=$limitation},
  @{id='BINH-EXPRESSION-05';file='character_binh_expression_05_concerned_official_v01.png';type='bust-up expression portrait';group='portraits';label='05 · Concerned';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=816;y=225;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Concerned expression; detached tear mark remains visible in the opaque source panel';limitation=($limitation+' Largest-component mask omits detached annotation marks when they are separate from the character.')},
  @{id='BINH-EXPRESSION-06';file='character_binh_expression_06_surprised_official_v01.png';type='bust-up expression portrait';group='portraits';label='06 · Surprised';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=992;y=225;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Surprised expression with detached exclamation mark in the source panel';limitation=($limitation+' Largest-component mask omits detached annotation marks when they are separate from the character.')},
  @{id='BINH-EXPRESSION-07';file='character_binh_expression_07_worried_official_v01.png';type='bust-up expression portrait';group='portraits';label='07 · Worried';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=1168;y=225;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Worried expression with a detached breath-puff mark in the source panel';limitation=($limitation+' Largest-component mask omits detached annotation marks when they are separate from the character.')},
  @{id='BINH-EXPRESSION-08';file='character_binh_expression_08_tired_official_v01.png';type='bust-up expression portrait';group='portraits';label='08 · Tired';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=1344;y=225;w=150;h=150;exclude_bottom=$true;keep_all_foreground=$false;observed='Tired expression with closed eyes';limitation=$limitation},
  @{id='BINH-SPRITE-FRONT';file='character_binh_standing_front_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Front';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=110;y=72;w=130;h=284;exclude_bottom=$false;keep_all_foreground=$false;observed='Front view with delivery uniform and crossbody bag';limitation=$limitation},
  @{id='BINH-SPRITE-RIGHT';file='character_binh_standing_right_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Right';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=278;y=72;w=120;h=284;exclude_bottom=$false;keep_all_foreground=$false;observed='Right-facing side view';limitation=$limitation},
  @{id='BINH-SPRITE-BACK';file='character_binh_standing_back_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Back';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=434;y=72;w=122;h=284;exclude_bottom=$false;keep_all_foreground=$false;observed='Back view with diagonal delivery strap';limitation=$limitation},
  @{id='BINH-SPRITE-LEFT';file='character_binh_standing_left_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Left';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=606;y=72;w=122;h=284;exclude_bottom=$false;keep_all_foreground=$false;observed='Left-facing side view';limitation=$limitation},
  @{id='BINH-POSE-01';file='character_binh_pose_01_carrying_parcel_official_v01.png';type='additional pose cutout';group='poses';label='Carrying parcel';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=1213;y=439;w=111;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Carrying a cardboard parcel';limitation=$limitation},
  @{id='BINH-POSE-02';file='character_binh_pose_02_checking_receipt_official_v01.png';type='additional pose cutout';group='poses';label='Checking receipt';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=1317;y=439;w=106;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Checking a receipt';limitation=$limitation},
  @{id='BINH-POSE-03';file='character_binh_pose_03_delivery_bag_back_official_v01.png';type='additional pose cutout';group='poses';label='Delivery bag back view';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=1415;y=439;w=103;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Back view showing the delivery bag';limitation=$limitation},
  @{id='BINH-PROP-01';file='prop_binh_cardboard_parcel_official_v01.png';type='prop cutout';group='props';label='Cardboard parcel';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1223;y=720;w=75;h=58;exclude_bottom=$false;keep_all_foreground=$false;observed='Cardboard delivery parcel';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-PROP-02';file='prop_binh_receipt_official_v01.png';type='prop cutout';group='props';label='Receipt';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1306;y=716;w=70;h=66;exclude_bottom=$false;keep_all_foreground=$false;observed='Paper receipt';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-PROP-03';file='prop_binh_smartphone_official_v01.png';type='prop cutout';group='props';label='Smartphone';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1382;y=720;w=50;h=66;exclude_bottom=$false;keep_all_foreground=$false;observed='Smartphone';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-PROP-04';file='prop_binh_delivery_backpack_official_v01.png';type='prop cutout';group='props';label='Delivery backpack';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1440;y=715;w=64;h=72;exclude_bottom=$false;keep_all_foreground=$false;observed='Delivery backpack';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-PROP-05';file='prop_binh_motorcycle_helmet_official_v01.png';type='prop cutout';group='props';label='Motorcycle helmet';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1220;y=788;w=90;h=83;exclude_bottom=$false;keep_all_foreground=$false;observed='Motorcycle helmet';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-PROP-06';file='prop_binh_scooter_official_v01.png';type='prop cutout';group='props';label='Scooter';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1327;y=784;w=153;h=94;exclude_bottom=$false;keep_all_foreground=$false;observed='Delivery scooter';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-VFX-01';file='vfx_binh_dialogue_bubble_official_v01.png';type='VFX icon cutout';group='vfx';label='Dialogue bubble';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1223;y=936;w=62;h=55;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Dialogue bubble';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-VFX-02';file='vfx_binh_question_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Question mark';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1298;y=933;w=49;h=58;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Question mark';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-VFX-03';file='vfx_binh_exclamation_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Exclamation mark';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1360;y=933;w=31;h=58;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Exclamation mark';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-VFX-04';file='vfx_binh_sparkles_official_v01.png';type='VFX icon cutout';group='vfx';label='Sparkles';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1397;y=934;w=61;h=55;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Sparkles';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='BINH-VFX-05';file='vfx_binh_location_pin_official_v01.png';type='VFX icon cutout';group='vfx';label='Location pin';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1458;y=931;w=48;h=58;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Location pin';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'}
)
foreach($cutout in $cutouts){Export-Cutout $cutout}

$panelSpecs=@(
  @{id='BINH-REF-TURNAROUND';file='character_binh_turnaround_reference_v01.png';type='turnaround reference panel';group='panel_turnaround';label='Turnaround panel';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=16;y=47;w=750;h=346;limitation='Opaque panel with title, labels, border, and baked checkerboard; reference only.'},
  @{id='BINH-REF-EXPRESSIONS';file='character_binh_expressions_reference_v01.png';type='expressions reference panel';group='panel_expressions';label='Expressions panel';output_dir='StartAgain_Assets/02_Character_Expressions/Binh';x=782;y=35;w=738;h=358;limitation='Opaque panel with eight existing expressions and baked checkerboard; reference only.'},
  @{id='BINH-REF-PALETTE';file='reference_binh_color_palette_source_panel.png';type='color palette reference panel';group='panel_palette';label='Palette panel';output_dir='StartAgain_Assets/07_Processed_Assets/Binh';x=16;y=398;w=465;h=205;limitation='Opaque source panel; printed hex labels are transcribed separately.'},
  @{id='BINH-REF-ANIMATION';file='character_binh_animation_rows_reference_v01.png';type='animation examples reference panel';group='panel_animation';label='Animation rows';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=488;y=398;w=709;h=600;limitation='Rows stay intact; exact frame rectangles, timing, pivots, and runtime frame size are unspecified.'},
  @{id='BINH-REF-POSES';file='character_binh_additional_poses_reference_v01.png';type='additional poses reference panel';group='panel_poses';label='Additional poses';output_dir='StartAgain_Assets/03_Character_Sprites/Binh';x=1204;y=398;w=316;h=266;limitation='Three supplied poses remain intact in the labeled source panel.'},
  @{id='BINH-REF-PROPS';file='prop_binh_items_reference_v01.png';type='props reference panel';group='panel_props';label='Props panel';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1204;y=676;w=316;h=214;limitation='Six supplied item drawings remain intact in the labeled source panel.'},
  @{id='BINH-REF-VFX';file='vfx_binh_effects_reference_v01.png';type='VFX reference panel';group='panel_vfx';label='VFX panel';output_dir='StartAgain_Assets/05_Scene_Elements/Binh';x=1204;y=898;w=316;h=99;limitation='Five supplied effects remain intact in the labeled source panel.'}
)
foreach($panel in $panelSpecs){Export-ReferencePanel $panel}

function New-ContactSheet([string]$group,[string]$file,[string]$title) {
  $items=@($groups[$group]);$cols=if($items.Count -ge 6){3}elseif($items.Count -ge 4){4}else{$items.Count};if($cols -lt 1){return};$rows=[int][Math]::Ceiling($items.Count/[double]$cols)
  $cellW=330;$cellH=360;$margin=14;$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $card=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'));$ink=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'));$titleFont=[System.Drawing.Font]::new('Arial',13,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel);$smallFont=[System.Drawing.Font]::new('Arial',10,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
  for($i=0;$i -lt $items.Count;$i++){$it=$items[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/[double]$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin);$g.FillRectangle($card,$x,$y,$cellW,$cellH);$g.DrawString($it.label,$titleFont,$ink,$x+8,$y+7)
    $img=[System.Drawing.Bitmap]::new($it.path);$availW=$cellW-26;$availH=$cellH-128;$scale=[Math]::Min($availW/$img.Width,$availH/$img.Height);$dw=[Math]::Max(1,[int]($img.Width*$scale));$dh=[Math]::Max(1,[int]($img.Height*$scale));$g.DrawImage($img,[System.Drawing.Rectangle]::new($x+[int](($cellW-$dw)/2),$y+30+[int](($availH-$dh)/2),$dw,$dh));$img.Dispose()
    $g.DrawString(('File: '+$it.file),$smallFont,$ink,$x+8,$y+$cellH-92);$g.DrawString('Source: Bảng nhân vật pixel Bình — Tài xế giao hàng.png',$smallFont,$ink,$x+8,$y+$cellH-74);$g.DrawString(('Region: '+$it.source_region+' · source 1536x1024'),$smallFont,$ink,$x+8,$y+$cellH-56);$g.DrawString(('Output: '+$it.size+' · Status: '+$it.status),$smallFont,$ink,$x+8,$y+$cellH-38)
  }
  $sheetPath=Join-Path $contactDir $file;$sheet.Save($sheetPath,[System.Drawing.Imaging.ImageFormat]::Png);$sheet.Dispose();$g.Dispose();$card.Dispose();$ink.Dispose();$titleFont.Dispose();$smallFont.Dispose()
  Write-Output ('Contact sheet: '+$sheetPath)
}

$contactSpecs=@(
  @{group='portraits';file='binh_official_dialogue_portraits_v01.png';title='Binh dialogue portraits'},
  @{group='turnaround';file='binh_official_turnaround_cutouts_v01.png';title='Binh turnaround'},
  @{group='poses';file='binh_official_additional_poses_v01.png';title='Binh additional poses'},
  @{group='props';file='binh_official_props_v01.png';title='Binh props'},
  @{group='vfx';file='binh_official_vfx_v01.png';title='Binh VFX'},
  @{group='panel_turnaround';file='binh_turnaround_reference_v01.png';title='Binh turnaround source panel'},
  @{group='panel_expressions';file='binh_expressions_reference_v01.png';title='Binh expressions source panel'},
  @{group='panel_palette';file='binh_palette_reference_v01.png';title='Binh palette source panel'},
  @{group='panel_animation';file='binh_animation_reference_rows_v01.png';title='Binh animation source rows'},
  @{group='panel_poses';file='binh_additional_poses_reference_v01.png';title='Binh additional poses panel'},
  @{group='panel_props';file='binh_props_reference_v01.png';title='Binh props source panel'},
  @{group='panel_vfx';file='binh_vfx_reference_v01.png';title='Binh VFX source panel'}
)
foreach($cs in $contactSpecs){New-ContactSheet $cs.group $cs.file $cs.title}

# Read swatch-center RGB values and compare against the printed hex labels in the source panel.
$swatches=@(
  @{label='BINH-INK';printed='#2F2E3A';x=63;y=470},@{label='BINH-UNIFORM';printed='#4A5D7A';x=134;y=470},@{label='BINH-UNIFORM-LIGHT';printed='#6F8CB8';x=207;y=470},
  @{label='BINH-NEUTRAL-LIGHT';printed='#D9D9D9';x=280;y=470},@{label='BINH-SKIN-LIGHT';printed='#F4C9A9';x=353;y=470},@{label='BINH-LEATHER';printed='#8B705F';x=426;y=470},
  @{label='BINH-DARK-TEAL';printed='#2B3A47';x=63;y=552},@{label='BINH-DARK-BLUE';printed='#3F4F6B';x=134;y=552},@{label='BINH-NEUTRAL-MID';printed='#9CA3AF';x=207;y=552},
  @{label='BINH-BLUE-GRAY';printed='#5E6B8A';x=280;y=552},@{label='BINH-HAIR-LIGHT';printed='#8A9EB3';x=353;y=552},@{label='BINH-NEUTRAL-COOL';printed='#C0C6D4';x=426;y=552}
)
foreach($sw in $swatches){$c=$source.GetPixel($sw.x,$sw.y);$sw|Add-Member -NotePropertyName sampled_rgb -NotePropertyValue @($c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName sampled_hex -NotePropertyValue ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName label_matches_sample -NotePropertyValue ($sw.printed -eq ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B));$sw|Add-Member -NotePropertyName interpretation -NotePropertyValue 'Printed source label preserved separately; sampled raster center can differ because the swatch is shaded/softened in the flattened image.'}
$palettePath=Join-Path $workDir 'thu_official_palette_samples.json';$swatches|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $palettePath -Encoding UTF8

$manifestPath=Join-Path $root '01_Character_Portraits\Binh\asset_manifest.json';New-Item -ItemType Directory -Force -Path (Split-Path $manifestPath -Parent)|Out-Null
$contactSheets=@($contactSpecs|ForEach-Object{'StartAgain_Assets/08_Contact_Sheets/Binh/'+$_.file})
<<<<<<< HEAD
$manifest=[ordered]@{manifest_version='1.0';project='Banyan Days';character_id='npc_binh';npc_code='NPC-002';display_name='Bình';role='Delivery driver';extraction_batch='Official Bình image asset extraction — 2026-12-08';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel Bình — Tài xế giao hàng.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_binh_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/binh_official_source_working/thu_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/binh_official_source_working/extract_binh_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='all source components retained for effect icons; largest component retained for props'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=6;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
=======
$manifest=[ordered]@{manifest_version='1.0';project='START AGAIN';character_id='npc_binh';npc_code='NPC-002';display_name='Bình';role='Delivery driver';extraction_batch='Official Bình image asset extraction — 2026-12-08';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel Bình — Tài xế giao hàng.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_binh_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/binh_official_source_working/binh_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/binh_official_source_working/extract_binh_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='all source components retained for effect icons; largest component retained for props'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=6;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$manifest|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $manifestPath -Encoding UTF8
$source.Dispose()
Write-Output ('Manifest: '+$manifestPath)
Write-Output ('Palette swatches sampled: '+$swatches.Count+'; printed labels preserved separately from raster samples')
Write-Output ('Assets: '+$manifestAssets.Count+'; contact sheets: '+$contactSpecs.Count)



