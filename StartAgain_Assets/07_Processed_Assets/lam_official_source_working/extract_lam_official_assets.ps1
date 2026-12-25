Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Lam/lam_official_npc005_operations_partner_board_2026-12-09.png'
$sourcePath = Join-Path $projectRoot ($sourceRelative.Replace('/', '\'))
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$contactDir = Join-Path $root '08_Contact_Sheets\Lam'
$workDir = Join-Path $root '07_Processed_Assets\lam_official_source_working'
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
  if($spec.ignore_top_rows){$asset['processing_history']=@($asset['processing_history'])+@('Ignored '+[int]$spec.ignore_top_rows+' top crop rows to remove unrelated title-bar residue; retained source RGB unchanged.')}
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
  @{id='LAM-PORTRAIT-OFFICIAL-01';file='character_lam_bustup_official_v01.png';type='bust-up dialogue portrait';group='portraits';label='Main portrait';output_dir='StartAgain_Assets/01_Character_Portraits/Lam';x=50;y=620;w=378;h=376;exclude_bottom=$false;keep_all_foreground=$false;observed='Official three-quarter bust portrait';limitation=($limitation+' The source portrait is bounded by the portrait panel and does not show a full-body figure.')},
  @{id='LAM-EXPRESSION-01';file='character_lam_expression_01_neutral_official_v01.png';type='bust-up expression portrait';group='portraits';label='01 · Neutral';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=798;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Closed-mouth neutral expression';limitation=$limitation},
  @{id='LAM-EXPRESSION-02';file='character_lam_expression_02_serious_official_v01.png';type='bust-up expression portrait';group='portraits';label='02 · Serious';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=974;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Serious expression';limitation=$limitation},
  @{id='LAM-EXPRESSION-03';file='character_lam_expression_03_speaking_official_v01.png';type='bust-up expression portrait';group='portraits';label='03 · Speaking';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=1150;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Open-mouth speaking expression';limitation=$limitation},
  @{id='LAM-EXPRESSION-04';file='character_lam_expression_04_laughing_official_v01.png';type='bust-up expression portrait';group='portraits';label='04 · Laughing';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=1326;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Eyes-closed laughing expression';limitation=$limitation},
  @{id='LAM-EXPRESSION-05';file='character_lam_expression_05_concerned_official_v01.png';type='bust-up expression portrait';group='portraits';label='05 · Concerned';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=798;y=230;w=160;h=174;exclude_bottom=$true;keep_all_foreground=$false;observed='Concerned expression';limitation=$limitation},
  @{id='LAM-EXPRESSION-06';file='character_lam_expression_06_thoughtful_official_v01.png';type='bust-up expression portrait';group='portraits';label='06 · Thoughtful';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=974;y=230;w=160;h=174;exclude_bottom=$true;keep_all_foreground=$false;observed='Thoughtful expression with hand at chin';limitation=$limitation},
  @{id='LAM-EXPRESSION-07';file='character_lam_expression_07_worried_official_v01.png';type='bust-up expression portrait';group='portraits';label='07 · Worried';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=1150;y=230;w=160;h=174;exclude_bottom=$true;keep_all_foreground=$false;observed='Worried expression with a visible sweat mark in source panel';limitation=($limitation+' Detached sweat mark is not included in the face cutout.')},
  @{id='LAM-EXPRESSION-08';file='character_lam_expression_08_startled_official_v01.png';type='bust-up expression portrait';group='portraits';label='08 · Startled';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=1326;y=230;w=160;h=174;exclude_bottom=$true;keep_all_foreground=$false;observed='Open-mouth startled expression; detached blue exclamation marks remain in the source panel';limitation=($limitation+' Detached annotation marks are not included in the face cutout.')},
  @{id='LAM-SPRITE-FRONT';file='character_lam_standing_front_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Front';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=104;y=72;w=124;h=304;exclude_bottom=$false;keep_all_foreground=$false;ignore_top_rows=10;observed='Front view wearing navy shirt, khaki trousers, lanyard and ID card';limitation='The turnaround title badge overlaps the top of this crop. The first ten crop rows are masked; no occluded hair is reconstructed.'+$limitation},
  @{id='LAM-SPRITE-RIGHT';file='character_lam_standing_right_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Right';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=265;y=72;w=132;h=304;exclude_bottom=$false;keep_all_foreground=$false;observed='Right-facing side view';limitation=$limitation},
  @{id='LAM-SPRITE-BACK';file='character_lam_standing_back_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Back';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=432;y=72;w=127;h=304;exclude_bottom=$false;keep_all_foreground=$false;observed='Back view';limitation=$limitation},
  @{id='LAM-SPRITE-LEFT';file='character_lam_standing_left_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Left';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=594;y=72;w=130;h=304;exclude_bottom=$false;keep_all_foreground=$false;observed='Left-facing side view';limitation=$limitation},
  @{id='LAM-POSE-01';file='character_lam_pose_01_reviewing_document_official_v01.png';type='additional pose cutout';group='poses';label='Reviewing document';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=1208;y=460;w=112;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Holding and reviewing a document';limitation=$limitation},
  @{id='LAM-POSE-02';file='character_lam_pose_02_thinking_official_v01.png';type='additional pose cutout';group='poses';label='Thinking';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=1315;y=460;w=108;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Thinking with one hand at chin';limitation=$limitation},
  @{id='LAM-POSE-03';file='character_lam_pose_03_explaining_official_v01.png';type='additional pose cutout';group='poses';label='Explaining';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=1418;y=458;w=102;h=222;exclude_bottom=$false;keep_all_foreground=$false;observed='Explaining with an open-hand gesture';limitation=$limitation},
  @{id='LAM-PROP-01';file='prop_lam_phone_01_official_v01.png';type='prop cutout';group='props';label='Phone 01';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1212;y=747;w=72;h=92;exclude_bottom=$false;keep_all_foreground=$false;observed='Dark phone-like device';limitation='Small item in a flattened checkerboard source; inspect pale edge pixels and detail readability.'},
  @{id='LAM-PROP-02';file='prop_lam_clipboard_official_v01.png';type='prop cutout';group='props';label='Clipboard';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1284;y=744;w=75;h=96;exclude_bottom=$false;keep_all_foreground=$false;observed='Clipboard with paper';limitation='Small item in a flattened checkerboard source; inspect pale edge pixels and detail readability.'},
  @{id='LAM-PROP-03';file='prop_lam_marked_document_official_v01.png';type='prop cutout';group='props';label='Marked document';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1358;y=744;w=80;h=96;exclude_bottom=$false;keep_all_foreground=$false;observed='Map-like or marked document with red location marks';limitation='Small item in a flattened checkerboard source; inspect pale edge pixels and detail readability.'},
  @{id='LAM-PROP-04';file='prop_lam_pen_official_v01.png';type='prop cutout';group='props';label='Pen';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1418;y=747;w=48;h=93;exclude_bottom=$false;keep_all_foreground=$false;observed='Pen';limitation='Small item in a flattened checkerboard source; inspect pale edge pixels and detail readability.'},
  @{id='LAM-PROP-05';file='prop_lam_phone_02_official_v01.png';type='prop cutout';group='props';label='Phone 02';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1470;y=746;w=55;h=94;exclude_bottom=$false;keep_all_foreground=$false;observed='Second dark phone-like device';limitation='Small item in a flattened checkerboard source; inspect pale edge pixels and detail readability.'},
  @{id='LAM-VFX-01';file='vfx_lam_dialogue_bubble_official_v01.png';type='VFX icon cutout';group='vfx';label='Dialogue bubble';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1220;y=922;w=68;h=72;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Dialogue bubble';limitation='Small icon in a flattened checkerboard source; inspect its alpha edge before production use.'},
  @{id='LAM-VFX-02';file='vfx_lam_question_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Question mark';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1288;y=920;w=66;h=74;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Question mark';limitation='Small icon in a flattened checkerboard source; inspect its alpha edge before production use.'},
  @{id='LAM-VFX-03';file='vfx_lam_exclamation_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Exclamation mark';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1348;y=920;w=45;h=75;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Exclamation mark';limitation='Small icon in a flattened checkerboard source; inspect its alpha edge before production use.'},
  @{id='LAM-VFX-04';file='vfx_lam_sparkles_official_v01.png';type='VFX icon cutout';group='vfx';label='Sparkles';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1392;y=920;w=66;h=74;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Sparkles';limitation='Small icon in a flattened checkerboard source; inspect its alpha edge before production use.'},
  @{id='LAM-VFX-05';file='vfx_lam_location_pin_official_v01.png';type='VFX icon cutout';group='vfx';label='Location pin';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1455;y=918;w=63;h=76;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Location pin';limitation='Small icon in a flattened checkerboard source; inspect its alpha edge before production use.'}
)
foreach($cutout in $cutouts){Export-Cutout $cutout}

$panelSpecs=@(
  @{id='LAM-REF-TURNAROUND';file='character_lam_turnaround_reference_v01.png';type='turnaround reference panel';group='panel_turnaround';label='Turnaround panel';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=14;y=40;w=751;h=372;limitation='Opaque panel with heading, labels, border, and baked checkerboard; reference only.'},
  @{id='LAM-REF-EXPRESSIONS';file='character_lam_expressions_reference_v01.png';type='expressions reference panel';group='panel_expressions';label='Expressions panel';output_dir='StartAgain_Assets/02_Character_Expressions/Lam';x=779;y=20;w=742;h=391;limitation='Opaque panel with eight existing expressions and annotation marks; reference only.'},
  @{id='LAM-REF-PALETTE';file='reference_lam_color_palette_source_panel.png';type='color palette reference panel';group='panel_palette';label='Palette panel';output_dir='StartAgain_Assets/07_Processed_Assets/Lam';x=14;y=416;w=468;h=201;limitation='Opaque source panel; printed hex labels are transcribed separately.'},
  @{id='LAM-REF-ANIMATION';file='character_lam_animation_rows_reference_v01.png';type='animation examples reference panel';group='panel_animation';label='Animation rows';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=488;y=415;w=709;h=584;limitation='Rows stay intact; exact frame rectangles, timing, pivots, and runtime frame size are unspecified.'},
  @{id='LAM-REF-POSES';file='character_lam_additional_poses_reference_v01.png';type='additional poses reference panel';group='panel_poses';label='Additional poses';output_dir='StartAgain_Assets/03_Character_Sprites/Lam';x=1204;y=415;w=317;h=275;limitation='Three supplied poses remain intact in the labeled source panel.'},
  @{id='LAM-REF-PROPS';file='prop_lam_items_reference_v01.png';type='props reference panel';group='panel_props';label='Props panel';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1204;y=696;w=317;h=180;limitation='Five supplied items remain intact in the labeled source panel.'},
  @{id='LAM-REF-VFX';file='vfx_lam_effects_reference_v01.png';type='VFX reference panel';group='panel_vfx';label='VFX panel';output_dir='StartAgain_Assets/05_Scene_Elements/Lam';x=1204;y=878;w=317;h=119;limitation='Five supplied effects remain intact in the labeled source panel.'}
)
foreach($panel in $panelSpecs){Export-ReferencePanel $panel}

function New-ContactSheet([string]$group,[string]$file,[string]$title) {
  $items=@($groups[$group]);$cols=if($items.Count -ge 6){3}elseif($items.Count -ge 4){4}else{$items.Count};if($cols -lt 1){return};$rows=[int][Math]::Ceiling($items.Count/[double]$cols)
  $cellW=330;$cellH=360;$margin=14;$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $card=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'));$ink=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'));$titleFont=[System.Drawing.Font]::new('Arial',13,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel);$smallFont=[System.Drawing.Font]::new('Arial',10,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
  for($i=0;$i -lt $items.Count;$i++){$it=$items[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/[double]$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin);$g.FillRectangle($card,$x,$y,$cellW,$cellH);$g.DrawString($it.label,$titleFont,$ink,$x+8,$y+7)
    $img=[System.Drawing.Bitmap]::new($it.path);$availW=$cellW-26;$availH=$cellH-128;$scale=[Math]::Min($availW/$img.Width,$availH/$img.Height);$dw=[Math]::Max(1,[int]($img.Width*$scale));$dh=[Math]::Max(1,[int]($img.Height*$scale));$g.DrawImage($img,[System.Drawing.Rectangle]::new($x+[int](($cellW-$dw)/2),$y+30+[int](($availH-$dh)/2),$dw,$dh));$img.Dispose()
    $g.DrawString(('File: '+$it.file),$smallFont,$ink,$x+8,$y+$cellH-92);$g.DrawString('Source: Bảng nhân vật pixel art Lâm – NPC-005.png',$smallFont,$ink,$x+8,$y+$cellH-74);$g.DrawString(('Region: '+$it.source_region+' · source 1536x1024'),$smallFont,$ink,$x+8,$y+$cellH-56);$g.DrawString(('Output: '+$it.size+' · Status: '+$it.status),$smallFont,$ink,$x+8,$y+$cellH-38)
  }
  $sheetPath=Join-Path $contactDir $file;$sheet.Save($sheetPath,[System.Drawing.Imaging.ImageFormat]::Png);$sheet.Dispose();$g.Dispose();$card.Dispose();$ink.Dispose();$titleFont.Dispose();$smallFont.Dispose()
  Write-Output ('Contact sheet: '+$sheetPath)
}

$contactSpecs=@(
  @{group='portraits';file='lam_official_dialogue_portraits_v01.png';title='Lam dialogue portraits'},
  @{group='turnaround';file='lam_official_turnaround_cutouts_v01.png';title='Lam turnaround'},
  @{group='poses';file='lam_official_additional_poses_v01.png';title='Lam additional poses'},
  @{group='props';file='lam_official_props_v01.png';title='Lam props'},
  @{group='vfx';file='lam_official_vfx_v01.png';title='Lam VFX'},
  @{group='panel_turnaround';file='lam_turnaround_reference_v01.png';title='Lam turnaround source panel'},
  @{group='panel_expressions';file='lam_expressions_reference_v01.png';title='Lam expressions source panel'},
  @{group='panel_palette';file='lam_palette_reference_v01.png';title='Lam palette source panel'},
  @{group='panel_animation';file='lam_animation_reference_rows_v01.png';title='Lam animation source rows'},
  @{group='panel_poses';file='lam_additional_poses_reference_v01.png';title='Lam additional poses panel'},
  @{group='panel_props';file='lam_props_reference_v01.png';title='Lam props source panel'},
  @{group='panel_vfx';file='lam_vfx_reference_v01.png';title='Lam VFX source panel'}
)
foreach($cs in $contactSpecs){New-ContactSheet $cs.group $cs.file $cs.title}

# Read swatch-center RGB values and compare against the printed hex labels in the source panel.
$swatches=@(
  @{label='LAM-NAVY-DARK';printed='#2E2F4A';x=60;y=485},@{label='LAM-NAVY-MID';printed='#3F4A6B';x=132;y=485},@{label='LAM-SLATE';printed='#6B7A9E';x=204;y=485},
  @{label='LAM-BLUE-GRAY-LIGHT';printed='#A8B2C8';x=278;y=485},@{label='LAM-PALE-GRAY';printed='#D6D9E6';x=350;y=485},@{label='LAM-CHARCOAL';printed='#2B2B2B';x=426;y=485},
  @{label='LAM-WARM-BROWN';printed='#8B735F';x=60;y=562},@{label='LAM-SAND';printed='#B3997A';x=132;y=562},@{label='LAM-KHAKI-LIGHT';printed='#E3DCC4';x=204;y=562},
  @{label='LAM-GREEN-ACCENT';printed='#7ABF6B';x=278;y=562},@{label='LAM-RED-ACCENT';printed='#9E5F5F';x=350;y=562},@{label='LAM-GRAY';printed='#B0B0B0';x=426;y=562}
)
foreach($sw in $swatches){$c=$source.GetPixel($sw.x,$sw.y);$sw|Add-Member -NotePropertyName sampled_rgb -NotePropertyValue @($c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName sampled_hex -NotePropertyValue ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName label_matches_sample -NotePropertyValue ($sw.printed -eq ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B));$sw|Add-Member -NotePropertyName interpretation -NotePropertyValue 'Printed source label preserved separately; sampled raster center can differ because the swatch is shaded/softened in the flattened image.'}
$palettePath=Join-Path $workDir 'lam_official_palette_samples.json';$swatches|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $palettePath -Encoding UTF8

$manifestPath=Join-Path $root '01_Character_Portraits\Lam\asset_manifest.json';New-Item -ItemType Directory -Force -Path (Split-Path $manifestPath -Parent)|Out-Null
$contactSheets=@($contactSpecs|ForEach-Object{'StartAgain_Assets/08_Contact_Sheets/Lam/'+$_.file})
<<<<<<< HEAD
$manifest=[ordered]@{manifest_version='1.0';project='Banyan Days';character_id='npc_lam';npc_code='NPC-005';display_name='Lâm';role='Operations Partner';extraction_batch='Official Lâm image asset extraction — 2026-12-09';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel art Lâm – NPC-005.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_lam_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/lam_official_source_working/lam_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/lam_official_source_working/extract_lam_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='all source components retained for effect icons; largest component retained for props'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=5;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
=======
$manifest=[ordered]@{manifest_version='1.0';project='START AGAIN';character_id='npc_lam';npc_code='NPC-005';display_name='Lâm';role='Operations Partner';extraction_batch='Official Lâm image asset extraction — 2026-12-09';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel art Lâm – NPC-005.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_lam_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/lam_official_source_working/lam_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/lam_official_source_working/extract_lam_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='all source components retained for effect icons; largest component retained for props'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=5;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$manifest|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $manifestPath -Encoding UTF8
$source.Dispose()
Write-Output ('Manifest: '+$manifestPath)
Write-Output ('Palette swatches sampled: '+$swatches.Count+'; printed labels preserved separately from raster samples')
Write-Output ('Assets: '+$manifestAssets.Count+'; contact sheets: '+$contactSpecs.Count)






