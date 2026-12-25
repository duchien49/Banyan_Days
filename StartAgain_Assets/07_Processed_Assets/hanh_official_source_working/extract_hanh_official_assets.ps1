Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Hanh/hanh_official_market_coordinator_board_2026-12-08.png'
$sourcePath = Join-Path $projectRoot ($sourceRelative.Replace('/', '\'))
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$contactDir = Join-Path $root '08_Contact_Sheets\Hanh'
$workDir = Join-Path $root '07_Processed_Assets\hanh_official_source_working'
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
  @{id='HANH-PORTRAIT-OFFICIAL-01';file='character_hanh_bustup_official_v01.png';type='bust-up dialogue portrait';group='portraits';label='Main portrait';output_dir='StartAgain_Assets/01_Character_Portraits/Hanh';x=56;y=620;w=360;h=376;exclude_bottom=$true;keep_all_foreground=$false;observed='Official three-quarter bust portrait';limitation=($limitation+' Lower torso is clipped by the source panel.')},
  @{id='HANH-EXPRESSION-01';file='character_hanh_expression_01_serious_official_v01.png';type='bust-up expression portrait';group='portraits';label='01 · Serious';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=810;y=52;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Serious, concerned expression';limitation=$limitation},
  @{id='HANH-EXPRESSION-02';file='character_hanh_expression_02_gentle_official_v01.png';type='bust-up expression portrait';group='portraits';label='02 · Gentle';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=986;y=52;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Gentle expression with a slight smile';limitation=$limitation},
  @{id='HANH-EXPRESSION-03';file='character_hanh_expression_03_laughing_official_v01.png';type='bust-up expression portrait';group='portraits';label='03 · Laughing';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=1162;y=52;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Closed-eye laughing expression';limitation=$limitation},
  @{id='HANH-EXPRESSION-04';file='character_hanh_expression_04_speaking_official_v01.png';type='bust-up expression portrait';group='portraits';label='04 · Speaking';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=1332;y=52;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Open-mouth expression; detached exclamation mark remains in source panel';limitation=($limitation+' Largest-component mask omits detached annotation marks.')},
  @{id='HANH-EXPRESSION-05';file='character_hanh_expression_05_worried_official_v01.png';type='bust-up expression portrait';group='portraits';label='05 · Worried';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=810;y=224;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Worried expression';limitation=$limitation},
  @{id='HANH-EXPRESSION-06';file='character_hanh_expression_06_startled_official_v01.png';type='bust-up expression portrait';group='portraits';label='06 · Startled';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=986;y=224;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Open-mouth startled expression; detached exclamation mark remains in source panel';limitation=($limitation+' Largest-component mask omits detached annotation marks.')},
  @{id='HANH-EXPRESSION-07';file='character_hanh_expression_07_tired_official_v01.png';type='bust-up expression portrait';group='portraits';label='07 · Tired';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=1162;y=224;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Eyes-closed tired expression';limitation=$limitation},
  @{id='HANH-EXPRESSION-08';file='character_hanh_expression_08_thoughtful_official_v01.png';type='bust-up expression portrait';group='portraits';label='08 · Thoughtful';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=1332;y=224;w=150;h=160;exclude_bottom=$true;keep_all_foreground=$false;observed='Chin-resting thoughtful expression; speech bubble remains in source panel';limitation=($limitation+' Largest-component mask omits detached annotation marks.')},
  @{id='HANH-SPRITE-FRONT';file='character_hanh_standing_front_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Front';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=103;y=80;w=128;h=277;exclude_bottom=$false;keep_all_foreground=$false;ignore_top_rows=2;observed='Front view with purple blouse and tote bag';limitation='The title bar intrudes by two source rows at the top of this crop; those rows are masked without reconstructing hidden pixels.'+$limitation},
  @{id='HANH-SPRITE-RIGHT';file='character_hanh_standing_right_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Right';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=267;y=80;w=130;h=277;exclude_bottom=$false;keep_all_foreground=$false;observed='Right-facing side view';limitation=$limitation},
  @{id='HANH-SPRITE-BACK';file='character_hanh_standing_back_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Back';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=430;y=80;w=122;h=277;exclude_bottom=$false;keep_all_foreground=$false;observed='Back view with tied bun and shoulder tote';limitation=$limitation},
  @{id='HANH-SPRITE-LEFT';file='character_hanh_standing_left_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Left';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=598;y=80;w=125;h=277;exclude_bottom=$false;keep_all_foreground=$false;observed='Left-facing side view';limitation=$limitation},
  @{id='HANH-POSE-01';file='character_hanh_pose_01_carrying_produce_official_v01.png';type='additional pose cutout';group='poses';label='Carrying produce';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=1214;y=439;w=105;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Carrying a basket of produce';limitation=$limitation},
  @{id='HANH-POSE-02';file='character_hanh_pose_02_checking_clipboard_official_v01.png';type='additional pose cutout';group='poses';label='Checking clipboard';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=1318;y=439;w=102;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Checking a clipboard';limitation=$limitation},
  @{id='HANH-POSE-03';file='character_hanh_pose_03_folded_arms_official_v01.png';type='additional pose cutout';group='poses';label='Folded arms';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=1420;y=439;w=98;h=220;exclude_bottom=$false;keep_all_foreground=$false;observed='Standing with folded arms';limitation=$limitation},
  @{id='HANH-PROP-01';file='prop_hanh_produce_basket_official_v01.png';type='prop cutout';group='props';label='Produce basket';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1214;y=715;w=86;h=77;exclude_bottom=$false;keep_all_foreground=$false;observed='Woven basket with produce';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-PROP-02';file='prop_hanh_clipboard_official_v01.png';type='prop cutout';group='props';label='Clipboard';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1297;y=715;w=75;h=76;exclude_bottom=$false;keep_all_foreground=$false;observed='Clipboard with paper';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-PROP-03';file='prop_hanh_tote_bag_official_v01.png';type='prop cutout';group='props';label='Tote bag';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1368;y=706;w=74;h=85;exclude_bottom=$false;keep_all_foreground=$false;observed='Light tote bag with a leaf mark';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-PROP-04';file='prop_hanh_paper_stack_official_v01.png';type='prop cutout';group='props';label='Paper stack';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1448;y=715;w=68;h=76;exclude_bottom=$false;keep_all_foreground=$false;observed='Stack of papers';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-PROP-05';file='prop_hanh_conical_hat_official_v01.png';type='prop cutout';group='props';label='Conical hat';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1213;y=795;w=96;h=76;exclude_bottom=$false;keep_all_foreground=$false;observed='Conical hat';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-PROP-06';file='prop_hanh_leafy_greens_official_v01.png';type='prop cutout';group='props';label='Leafy greens';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1322;y=795;w=70;h=76;exclude_bottom=$false;keep_all_foreground=$false;observed='Leafy greens';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-PROP-07';file='prop_hanh_produce_crate_official_v01.png';type='prop cutout';group='props';label='Produce crate';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1403;y=795;w=115;h=78;exclude_bottom=$false;keep_all_foreground=$false;observed='Wooden crate with produce';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-VFX-01';file='vfx_hanh_dialogue_bubble_official_v01.png';type='VFX icon cutout';group='vfx';label='Dialogue bubble';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1221;y=929;w=70;h=60;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Dialogue bubble';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-VFX-02';file='vfx_hanh_question_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Question mark';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1290;y=925;w=58;h=62;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Question mark';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-VFX-03';file='vfx_hanh_exclamation_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Exclamation mark';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1348;y=924;w=38;h=65;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Exclamation mark';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-VFX-04';file='vfx_hanh_sparkles_official_v01.png';type='VFX icon cutout';group='vfx';label='Sparkles';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1391;y=925;w=67;h=64;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Sparkles';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'},
  @{id='HANH-VFX-05';file='vfx_hanh_location_pin_official_v01.png';type='VFX icon cutout';group='vfx';label='Location pin';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1458;y=923;w=57;h=66;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Location pin';limitation='Small icon from a flattened checkerboard source; inspect every edge before production use.'}
)
foreach($cutout in $cutouts){Export-Cutout $cutout}

$panelSpecs=@(
  @{id='HANH-REF-TURNAROUND';file='character_hanh_turnaround_reference_v01.png';type='turnaround reference panel';group='panel_turnaround';label='Turnaround panel';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=15;y=40;w=750;h=354;limitation='Opaque panel with title, labels, border, and baked checkerboard; reference only.'},
  @{id='HANH-REF-EXPRESSIONS';file='character_hanh_expressions_reference_v01.png';type='expressions reference panel';group='panel_expressions';label='Expressions panel';output_dir='StartAgain_Assets/02_Character_Expressions/Hanh';x=782;y=18;w=738;h=375;limitation='Opaque panel with eight existing expressions and annotation marks; reference only.'},
  @{id='HANH-REF-PALETTE';file='reference_hanh_color_palette_source_panel.png';type='color palette reference panel';group='panel_palette';label='Palette panel';output_dir='StartAgain_Assets/07_Processed_Assets/Hanh';x=15;y=398;w=468;h=206;limitation='Opaque source panel; printed hex labels are transcribed separately.'},
  @{id='HANH-REF-ANIMATION';file='character_hanh_animation_rows_reference_v01.png';type='animation examples reference panel';group='panel_animation';label='Animation rows';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=488;y=398;w=709;h=600;limitation='Rows stay intact; exact frame rectangles, timing, pivots, and runtime frame size are unspecified.'},
  @{id='HANH-REF-POSES';file='character_hanh_additional_poses_reference_v01.png';type='additional poses reference panel';group='panel_poses';label='Additional poses';output_dir='StartAgain_Assets/03_Character_Sprites/Hanh';x=1204;y=398;w=316;h=267;limitation='Three supplied poses remain intact in the labeled source panel.'},
  @{id='HANH-REF-PROPS';file='prop_hanh_items_reference_v01.png';type='props reference panel';group='panel_props';label='Props panel';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1204;y=676;w=316;h=214;limitation='Seven supplied items remain intact in the labeled source panel.'},
  @{id='HANH-REF-VFX';file='vfx_hanh_effects_reference_v01.png';type='VFX reference panel';group='panel_vfx';label='VFX panel';output_dir='StartAgain_Assets/05_Scene_Elements/Hanh';x=1204;y=891;w=316;h=106;limitation='Five supplied effects remain intact in the labeled source panel.'}
)
foreach($panel in $panelSpecs){Export-ReferencePanel $panel}

function New-ContactSheet([string]$group,[string]$file,[string]$title) {
  $items=@($groups[$group]);$cols=if($items.Count -ge 6){3}elseif($items.Count -ge 4){4}else{$items.Count};if($cols -lt 1){return};$rows=[int][Math]::Ceiling($items.Count/[double]$cols)
  $cellW=330;$cellH=360;$margin=14;$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $card=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'));$ink=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'));$titleFont=[System.Drawing.Font]::new('Arial',13,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel);$smallFont=[System.Drawing.Font]::new('Arial',10,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
  for($i=0;$i -lt $items.Count;$i++){$it=$items[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/[double]$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin);$g.FillRectangle($card,$x,$y,$cellW,$cellH);$g.DrawString($it.label,$titleFont,$ink,$x+8,$y+7)
    $img=[System.Drawing.Bitmap]::new($it.path);$availW=$cellW-26;$availH=$cellH-128;$scale=[Math]::Min($availW/$img.Width,$availH/$img.Height);$dw=[Math]::Max(1,[int]($img.Width*$scale));$dh=[Math]::Max(1,[int]($img.Height*$scale));$g.DrawImage($img,[System.Drawing.Rectangle]::new($x+[int](($cellW-$dw)/2),$y+30+[int](($availH-$dh)/2),$dw,$dh));$img.Dispose()
    $g.DrawString(('File: '+$it.file),$smallFont,$ink,$x+8,$y+$cellH-92);$g.DrawString('Source: Bảng nhân vật pixel art Cô Hạnh.png',$smallFont,$ink,$x+8,$y+$cellH-74);$g.DrawString(('Region: '+$it.source_region+' · source 1536x1024'),$smallFont,$ink,$x+8,$y+$cellH-56);$g.DrawString(('Output: '+$it.size+' · Status: '+$it.status),$smallFont,$ink,$x+8,$y+$cellH-38)
  }
  $sheetPath=Join-Path $contactDir $file;$sheet.Save($sheetPath,[System.Drawing.Imaging.ImageFormat]::Png);$sheet.Dispose();$g.Dispose();$card.Dispose();$ink.Dispose();$titleFont.Dispose();$smallFont.Dispose()
  Write-Output ('Contact sheet: '+$sheetPath)
}

$contactSpecs=@(
  @{group='portraits';file='hanh_official_dialogue_portraits_v01.png';title='Hanh dialogue portraits'},
  @{group='turnaround';file='hanh_official_turnaround_cutouts_v01.png';title='Hanh turnaround'},
  @{group='poses';file='hanh_official_additional_poses_v01.png';title='Hanh additional poses'},
  @{group='props';file='hanh_official_props_v01.png';title='Hanh props'},
  @{group='vfx';file='hanh_official_vfx_v01.png';title='Hanh VFX'},
  @{group='panel_turnaround';file='hanh_turnaround_reference_v01.png';title='Hanh turnaround source panel'},
  @{group='panel_expressions';file='hanh_expressions_reference_v01.png';title='Hanh expressions source panel'},
  @{group='panel_palette';file='hanh_palette_reference_v01.png';title='Hanh palette source panel'},
  @{group='panel_animation';file='hanh_animation_reference_rows_v01.png';title='Hanh animation source rows'},
  @{group='panel_poses';file='hanh_additional_poses_reference_v01.png';title='Hanh additional poses panel'},
  @{group='panel_props';file='hanh_props_reference_v01.png';title='Hanh props source panel'},
  @{group='panel_vfx';file='hanh_vfx_reference_v01.png';title='Hanh VFX source panel'}
)
foreach($cs in $contactSpecs){New-ContactSheet $cs.group $cs.file $cs.title}

# Read swatch-center RGB values and compare against the printed hex labels in the source panel.
$swatches=@(
  @{label='HANH-PURPLE-DARK';printed='#4B3B5B';x=63;y=470},@{label='HANH-PURPLE-MID';printed='#6A5B7A';x=134;y=470},@{label='HANH-PURPLE-LIGHT';printed='#8B7595';x=207;y=470},
  @{label='HANH-LAVENDER';printed='#B9A9C6';x=280;y=470},@{label='HANH-LIGHT-PALE';printed='#E6D8E6';x=353;y=470},@{label='HANH-BLUE-ACCENT';printed='#4A4AAA';x=426;y=470},
  @{label='HANH-CHARCOAL';printed='#2F2F2F';x=63;y=552},@{label='HANH-GRAY';printed='#6F6F6F';x=134;y=552},@{label='HANH-WARM-GRAY';printed='#A89F9F';x=207;y=552},
  @{label='HANH-PALE-ROSE';printed='#D4C9C9';x=280;y=552},@{label='HANH-MAUVE';printed='#8B5E72';x=353;y=552},@{label='HANH-SAND';printed='#C9A87B';x=426;y=552}
)
foreach($sw in $swatches){$c=$source.GetPixel($sw.x,$sw.y);$sw|Add-Member -NotePropertyName sampled_rgb -NotePropertyValue @($c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName sampled_hex -NotePropertyValue ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName label_matches_sample -NotePropertyValue ($sw.printed -eq ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B));$sw|Add-Member -NotePropertyName interpretation -NotePropertyValue 'Printed source label preserved separately; sampled raster center can differ because the swatch is shaded/softened in the flattened image.'}
$palettePath=Join-Path $workDir 'thu_official_palette_samples.json';$swatches|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $palettePath -Encoding UTF8

$manifestPath=Join-Path $root '01_Character_Portraits\Hanh\asset_manifest.json';New-Item -ItemType Directory -Force -Path (Split-Path $manifestPath -Parent)|Out-Null
$contactSheets=@($contactSpecs|ForEach-Object{'StartAgain_Assets/08_Contact_Sheets/Hanh/'+$_.file})
<<<<<<< HEAD
$manifest=[ordered]@{manifest_version='1.0';project='Banyan Days';character_id='npc_hanh';npc_code='NPC-003';display_name='Cô Hạnh';role='Market Coordinator';extraction_batch='Official Cô Hạnh image asset extraction — 2026-12-08';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel art Cô Hạnh.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_hanh_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/hanh_official_source_working/thu_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/hanh_official_source_working/extract_hanh_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='all source components retained for effect icons; largest component retained for props'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=7;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
=======
$manifest=[ordered]@{manifest_version='1.0';project='START AGAIN';character_id='npc_hanh';npc_code='NPC-003';display_name='Cô Hạnh';role='Market Coordinator';extraction_batch='Official Cô Hạnh image asset extraction — 2026-12-08';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng nhân vật pixel art Cô Hạnh.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_hanh_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/hanh_official_source_working/hanh_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/hanh_official_source_working/extract_hanh_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=40;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='all source components retained for effect icons; largest component retained for props'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=7;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$manifest|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $manifestPath -Encoding UTF8
$source.Dispose()
Write-Output ('Manifest: '+$manifestPath)
Write-Output ('Palette swatches sampled: '+$swatches.Count+'; printed labels preserved separately from raster samples')
Write-Output ('Assets: '+$manifestAssets.Count+'; contact sheets: '+$contactSpecs.Count)




