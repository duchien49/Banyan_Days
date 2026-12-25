Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Walk_In_Customer/walk_in_customer_official_npc006_board_2026-12-09.png'
$sourcePath = Join-Path $projectRoot ($sourceRelative.Replace('/', '\'))
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash
$contactDir = Join-Path $root '08_Contact_Sheets\Walk_In_Customer'
$workDir = Join-Path $root '07_Processed_Assets\walk_in_customer_official_source_working'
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
    $candidate[$i]=($min -ge 150 -and ($max-$min) -le 16)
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
    processing_history=@('Cropped exact coordinates from the byte-identical user-designated official source','Removed perimeter-connected near-neutral light checkerboard pixels with minimum RGB 150 and maximum channel chroma 16','Added binary alpha only; no redraw, recolor, inpainting, or resizing')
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
  @{id='WALK-IN-CUSTOMER-PORTRAIT-01';file='character_walk_in_customer_bustup_official_v01.png';type='bust-up dialogue portrait';group='portraits';label='Main portrait · phone visible';output_dir='StartAgain_Assets/01_Character_Portraits/Walk_In_Customer';x=50;y=620;w=410;h=370;exclude_bottom=$false;keep_all_foreground=$false;observed='Official bust portrait; source crop includes smartphone at lower-right';limitation=($limitation+' The supplied portrait crop includes the visible phone and ends at the original panel framing; no missing body was reconstructed.')},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-01';file='character_walk_in_customer_expression_01_smiling_official_v01.png';type='bust-up expression portrait';group='portraits';label='01 · Smiling';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=798;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Smiling expression with hand raised near chest';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-02';file='character_walk_in_customer_expression_02_neutral_official_v01.png';type='bust-up expression portrait';group='portraits';label='02 · Neutral';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=974;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Neutral/slight smile expression';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-03';file='character_walk_in_customer_expression_03_laughing_official_v01.png';type='bust-up expression portrait';group='portraits';label='03 · Laughing';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=1150;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Laughing with closed eyes and source exclamation mark outside portrait crop';limitation=($limitation+' Detached mark is retained only in the opaque expressions panel.')},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-04';file='character_walk_in_customer_expression_04_surprised_official_v01.png';type='bust-up expression portrait';group='portraits';label='04 · Surprised';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=1326;y=50;w=160;h=171;exclude_bottom=$true;keep_all_foreground=$false;observed='Surprised expression; exclamation mark is outside portrait crop';limitation=($limitation+' Detached mark is retained only in the opaque expressions panel.')},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-05';file='character_walk_in_customer_expression_05_calm_official_v01.png';type='bust-up expression portrait';group='portraits';label='05 · Calm';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=798;y=228;w=160;h=165;exclude_bottom=$true;keep_all_foreground=$false;observed='Calm expression';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-06';file='character_walk_in_customer_expression_06_thoughtful_official_v01.png';type='bust-up expression portrait';group='portraits';label='06 · Thoughtful';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=974;y=228;w=160;h=165;exclude_bottom=$true;keep_all_foreground=$false;observed='Thoughtful expression with hand at chin';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-07';file='character_walk_in_customer_expression_07_questioning_official_v01.png';type='bust-up expression portrait';group='portraits';label='07 · Questioning';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=1150;y=228;w=160;h=165;exclude_bottom=$true;keep_all_foreground=$false;observed='Questioning/curious expression with question mark outside portrait crop';limitation=($limitation+' Detached mark is retained only in the opaque expressions panel.')},
  @{id='WALK-IN-CUSTOMER-EXPRESSION-08';file='character_walk_in_customer_expression_08_worried_official_v01.png';type='bust-up expression portrait';group='portraits';label='08 · Worried';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=1326;y=228;w=160;h=165;exclude_bottom=$true;keep_all_foreground=$false;observed='Worried expression with source sweat marks outside portrait crop';limitation=($limitation+' Detached marks are retained only in the opaque expressions panel.')},
  @{id='WALK-IN-CUSTOMER-SPRITE-FRONT';file='character_walk_in_customer_standing_front_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Front';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=88;y=70;w=140;h=288;exclude_bottom=$false;keep_all_foreground=$false;ignore_top_rows=12;observed='Front view with cream hoodie, jeans, phone, and leaf tote';limitation=($limitation+' Source section badge overlaps the top of the hair; badge pixels were excluded, and covered hair detail cannot be recovered.')},
  @{id='WALK-IN-CUSTOMER-SPRITE-RIGHT';file='character_walk_in_customer_standing_right_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Right';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=262;y=70;w=133;h=288;exclude_bottom=$false;keep_all_foreground=$false;observed='Right-facing side view with tote bag';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-SPRITE-BACK';file='character_walk_in_customer_standing_back_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Back';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=430;y=70;w=137;h=288;exclude_bottom=$false;keep_all_foreground=$false;observed='Back view with hoodie and tote bag';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-SPRITE-LEFT';file='character_walk_in_customer_standing_left_official_v01.png';type='standing turnaround cutout';group='turnaround';label='Left';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=599;y=70;w=119;h=288;exclude_bottom=$false;keep_all_foreground=$false;observed='Left-facing side view with tote bag';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-POSE-01';file='character_walk_in_customer_pose_01_holding_drink_official_v01.png';type='additional pose cutout';group='poses';label='Holding drink';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=1209;y=444;w=107;h=224;exclude_bottom=$false;keep_all_foreground=$false;observed='Holding a takeaway drink; tote bag also visible';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-POSE-02';file='character_walk_in_customer_pose_02_checking_phone_official_v01.png';type='additional pose cutout';group='poses';label='Checking phone';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=1314;y=444;w=109;h=224;exclude_bottom=$false;keep_all_foreground=$false;observed='Checking smartphone while carrying tote';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-POSE-03';file='character_walk_in_customer_pose_03_folded_arms_official_v01.png';type='additional pose cutout';group='poses';label='Folded arms';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=1415;y=444;w=107;h=224;exclude_bottom=$false;keep_all_foreground=$false;observed='Standing with folded arms and tote';limitation=$limitation},
  @{id='WALK-IN-CUSTOMER-PROP-01';file='prop_walk_in_customer_leaf_tote_bag_official_v01.png';type='prop cutout';group='props';label='Leaf-print tote';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1209;y=719;w=76;h=123;exclude_bottom=$false;keep_all_foreground=$false;observed='Pale tote bag with leaf print';limitation='Small prop in a flattened checkerboard source; inspect pale details and edge alpha.'},
  @{id='WALK-IN-CUSTOMER-PROP-02';file='prop_walk_in_customer_phone_official_v01.png';type='prop cutout';group='props';label='Phone';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1283;y=719;w=58;h=123;exclude_bottom=$false;keep_all_foreground=$false;observed='Dark smartphone';limitation='Small prop in a flattened checkerboard source; inspect edge alpha.'},
  @{id='WALK-IN-CUSTOMER-PROP-03';file='prop_walk_in_customer_takeaway_drink_official_v01.png';type='prop cutout';group='props';label='Takeaway drink';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1337;y=719;w=69;h=123;exclude_bottom=$false;keep_all_foreground=$false;observed='Takeaway drink cup with straw';limitation='Small prop in a flattened checkerboard source; inspect pale cup details and edge alpha.'},
  @{id='WALK-IN-CUSTOMER-PROP-04';file='prop_walk_in_customer_pink_tote_bag_official_v01.png';type='prop cutout';group='props';label='Pink tote';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1402;y=719;w=62;h=123;exclude_bottom=$false;keep_all_foreground=$false;observed='Pink tote bag';limitation='Small prop in a flattened checkerboard source; inspect pale edges and handle.'},
  @{id='WALK-IN-CUSTOMER-PROP-05';file='prop_walk_in_customer_wallet_official_v01.png';type='prop cutout';group='props';label='Wallet';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1460;y=719;w=64;h=123;exclude_bottom=$false;keep_all_foreground=$false;observed='Brown wallet';limitation='Small prop in a flattened checkerboard source; inspect edge alpha.'},
  @{id='WALK-IN-CUSTOMER-VFX-01';file='vfx_walk_in_customer_dialogue_bubble_official_v01.png';type='VFX icon cutout';group='vfx';label='Dialogue bubble';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1214;y=910;w=77;h=77;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Dialogue bubble';limitation='Small icon in a flattened checkerboard source; inspect alpha edges before production use.'},
  @{id='WALK-IN-CUSTOMER-VFX-02';file='vfx_walk_in_customer_question_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Question mark';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1288;y=910;w=55;h=77;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Question mark';limitation='Small icon in a flattened checkerboard source; inspect alpha edges before production use.'},
  @{id='WALK-IN-CUSTOMER-VFX-03';file='vfx_walk_in_customer_exclamation_mark_official_v01.png';type='VFX icon cutout';group='vfx';label='Exclamation mark';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1344;y=910;w=47;h=77;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Exclamation mark';limitation='Small icon in a flattened checkerboard source; inspect alpha edges before production use.'},
  @{id='WALK-IN-CUSTOMER-VFX-04';file='vfx_walk_in_customer_sparkles_official_v01.png';type='VFX icon cutout';group='vfx';label='Sparkles';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1389;y=910;w=68;h=77;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Sparkles';limitation='Small icon in a flattened checkerboard source; inspect alpha edges before production use.'},
  @{id='WALK-IN-CUSTOMER-VFX-05';file='vfx_walk_in_customer_heart_official_v01.png';type='VFX icon cutout';group='vfx';label='Heart';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1458;y=910;w=64;h=77;exclude_bottom=$false;keep_all_foreground=$true;min_component_pixels=1;observed='Heart';limitation='Small icon in a flattened checkerboard source; inspect alpha edges before production use.'}
)
foreach($cutout in $cutouts){Export-Cutout $cutout}

$panelSpecs=@(
  @{id='WALK-IN-CUSTOMER-REF-TURNAROUND';file='character_walk_in_customer_turnaround_reference_v01.png';type='turnaround reference panel';group='panel_turnaround';label='Turnaround panel';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=14;y=40;w=751;h=356;limitation='Opaque panel with labels, border and baked checkerboard; reference only.'},
  @{id='WALK-IN-CUSTOMER-REF-EXPRESSIONS';file='character_walk_in_customer_expressions_reference_v01.png';type='expressions reference panel';group='panel_expressions';label='Expressions panel';output_dir='StartAgain_Assets/02_Character_Expressions/Walk_In_Customer';x=779;y=20;w=742;h=375;limitation='Opaque panel with eight existing expressions and detached annotation marks; reference only.'},
  @{id='WALK-IN-CUSTOMER-REF-PALETTE';file='reference_walk_in_customer_color_palette_source_panel.png';type='color palette reference panel';group='panel_palette';label='Palette panel';output_dir='StartAgain_Assets/07_Processed_Assets/Walk_In_Customer';x=14;y=405;w=468;h=203;limitation='Opaque source panel; printed hex labels are transcribed separately.'},
  @{id='WALK-IN-CUSTOMER-REF-ANIMATION';file='character_walk_in_customer_animation_rows_reference_v01.png';type='animation examples reference panel';group='panel_animation';label='Animation rows';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=488;y=405;w=709;h=592;limitation='Eight labeled action rows remain intact; exact frame rectangles, timing, pivots, and runtime dimensions are unspecified.'},
  @{id='WALK-IN-CUSTOMER-REF-POSES';file='character_walk_in_customer_additional_poses_reference_v01.png';type='additional poses reference panel';group='panel_poses';label='Additional poses';output_dir='StartAgain_Assets/03_Character_Sprites/Walk_In_Customer';x=1204;y=405;w=317;h=266;limitation='Three supplied poses remain intact in the labeled source panel.'},
  @{id='WALK-IN-CUSTOMER-REF-PROPS';file='prop_walk_in_customer_items_reference_v01.png';type='props reference panel';group='panel_props';label='Props panel';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1204;y=681;w=317;h=171;limitation='Five supplied items remain intact in the labeled source panel.'},
  @{id='WALK-IN-CUSTOMER-REF-VFX';file='vfx_walk_in_customer_effects_reference_v01.png';type='VFX reference panel';group='panel_vfx';label='VFX panel';output_dir='StartAgain_Assets/05_Scene_Elements/Walk_In_Customer';x=1204;y=861;w=317;h=135;limitation='Five supplied effects remain intact in the labeled source panel.'}
)
foreach($panel in $panelSpecs){Export-ReferencePanel $panel}

function New-ContactSheet([string]$group,[string]$file,[string]$title) {
  $items=@($groups[$group]);$cols=if($items.Count -ge 6){3}elseif($items.Count -ge 4){4}else{$items.Count};if($cols -lt 1){return};$rows=[int][Math]::Ceiling($items.Count/[double]$cols)
  $cellW=330;$cellH=360;$margin=14;$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $card=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'));$ink=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'));$titleFont=[System.Drawing.Font]::new('Arial',13,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel);$smallFont=[System.Drawing.Font]::new('Arial',10,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
  for($i=0;$i -lt $items.Count;$i++){$it=$items[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/[double]$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin);$g.FillRectangle($card,$x,$y,$cellW,$cellH);$g.DrawString($it.label,$titleFont,$ink,$x+8,$y+7)
    $img=[System.Drawing.Bitmap]::new($it.path);$availW=$cellW-26;$availH=$cellH-128;$scale=[Math]::Min($availW/$img.Width,$availH/$img.Height);$dw=[Math]::Max(1,[int]($img.Width*$scale));$dh=[Math]::Max(1,[int]($img.Height*$scale));$g.DrawImage($img,[System.Drawing.Rectangle]::new($x+[int](($cellW-$dw)/2),$y+30+[int](($availH-$dh)/2),$dw,$dh));$img.Dispose()
    $g.DrawString(('File: '+$it.file),$smallFont,$ink,$x+8,$y+$cellH-92);$g.DrawString('Source: Bảng thiết kế NPC Khách Vãng Lai.png',$smallFont,$ink,$x+8,$y+$cellH-74);$g.DrawString(('Region: '+$it.source_region+' · source 1536x1024'),$smallFont,$ink,$x+8,$y+$cellH-56);$g.DrawString(('Output: '+$it.size+' · Status: '+$it.status),$smallFont,$ink,$x+8,$y+$cellH-38)
  }
  $sheetPath=Join-Path $contactDir $file;$sheet.Save($sheetPath,[System.Drawing.Imaging.ImageFormat]::Png);$sheet.Dispose();$g.Dispose();$card.Dispose();$ink.Dispose();$titleFont.Dispose();$smallFont.Dispose()
  Write-Output ('Contact sheet: '+$sheetPath)
}

$contactSpecs=@(
  @{group='portraits';file='walk_in_customer_official_dialogue_portraits_v01.png';title='Walk-in customer dialogue portraits'},
  @{group='turnaround';file='walk_in_customer_official_turnaround_cutouts_v01.png';title='Walk-in customer turnaround'},
  @{group='poses';file='walk_in_customer_official_additional_poses_v01.png';title='Walk-in customer additional poses'},
  @{group='props';file='walk_in_customer_official_props_v01.png';title='Walk-in customer props'},
  @{group='vfx';file='walk_in_customer_official_vfx_v01.png';title='Walk-in customer VFX'},
  @{group='panel_turnaround';file='walk_in_customer_turnaround_reference_v01.png';title='Walk-in customer turnaround source panel'},
  @{group='panel_expressions';file='walk_in_customer_expressions_reference_v01.png';title='Walk-in customer expressions source panel'},
  @{group='panel_palette';file='walk_in_customer_palette_reference_v01.png';title='Walk-in customer palette source panel'},
  @{group='panel_animation';file='walk_in_customer_animation_reference_rows_v01.png';title='Walk-in customer animation source rows'},
  @{group='panel_poses';file='walk_in_customer_additional_poses_reference_v01.png';title='Walk-in customer additional poses panel'},
  @{group='panel_props';file='walk_in_customer_props_reference_v01.png';title='Walk-in customer props source panel'},
  @{group='panel_vfx';file='walk_in_customer_vfx_reference_v01.png';title='Walk-in customer VFX source panel'}
)
foreach($cs in $contactSpecs){New-ContactSheet $cs.group $cs.file $cs.title}

# Read swatch-center RGB values and compare against the printed hex labels in the source panel.
$swatches=@(
  @{label='WALK-IN-CUSTOMER-CHARCOAL';printed='#2B2220';x=59;y=474},@{label='WALK-IN-CUSTOMER-WARM-DARK';printed='#4A3A34';x=133;y=474},@{label='WALK-IN-CUSTOMER-WARM-BROWN';printed='#8F6F5E';x=207;y=474},
  @{label='WALK-IN-CUSTOMER-HOODIE';printed='#F1EAE2';x=281;y=474},@{label='WALK-IN-CUSTOMER-LIGHT-DENIM';printed='#A9B7D1';x=355;y=474},@{label='WALK-IN-CUSTOMER-DARK-BLUE';printed='#3F4E6B';x=429;y=474},
  @{label='WALK-IN-CUSTOMER-SLATE';printed='#5A6B7E';x=59;y=552},@{label='WALK-IN-CUSTOMER-SAND';printed='#D6C9AB';x=133;y=552},@{label='WALK-IN-CUSTOMER-MID-GRAY';printed='#8B8B8B';x=207;y=552},
  @{label='WALK-IN-CUSTOMER-GRAY';printed='#A7A7A7';x=281;y=552},@{label='WALK-IN-CUSTOMER-PALE-BLUE';printed='#C7E1E6';x=355;y=552},@{label='WALK-IN-CUSTOMER-PALE';printed='#E6F1F7';x=429;y=552}
)
foreach($sw in $swatches){$c=$source.GetPixel($sw.x,$sw.y);$sw|Add-Member -NotePropertyName sampled_rgb -NotePropertyValue @($c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName sampled_hex -NotePropertyValue ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B);$sw|Add-Member -NotePropertyName label_matches_sample -NotePropertyValue ($sw.printed -eq ('#{0:X2}{1:X2}{2:X2}' -f $c.R,$c.G,$c.B));$sw|Add-Member -NotePropertyName interpretation -NotePropertyValue 'Printed source label preserved separately; sampled raster center can differ because the swatch is shaded/softened in the flattened image.'}
$palettePath=Join-Path $workDir 'walk_in_customer_official_palette_samples.json';$swatches|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $palettePath -Encoding UTF8

$manifestPath=Join-Path $root '01_Character_Portraits\Walk_In_Customer\asset_manifest.json';New-Item -ItemType Directory -Force -Path (Split-Path $manifestPath -Parent)|Out-Null
$contactSheets=@($contactSpecs|ForEach-Object{'StartAgain_Assets/08_Contact_Sheets/Walk_In_Customer/'+$_.file})
<<<<<<< HEAD
$manifest=[ordered]@{manifest_version='1.0';project='Banyan Days';character_id='npc_walk_in_customer';npc_code='NPC-006';display_name='Khách Vãng Lai';role='Walk-In Customer';extraction_batch='Official NPC-006 Walk-In Customer image asset extraction — 2026-12-09';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng thiết kế NPC Khách Vãng Lai.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_walk_in_customer_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/walk_in_customer_official_source_working/walk_in_customer_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/walk_in_customer_official_source_working/extract_walk_in_customer_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=16;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='largest connected item component retained for props; all remaining source components retained for effect icons'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=5;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
=======
$manifest=[ordered]@{manifest_version='1.0';project='START AGAIN';character_id='npc_walk_in_customer';npc_code='NPC-006';display_name='Khách Vãng Lai';role='Walk-In Customer';extraction_batch='Official NPC-006 Walk-In Customer image asset extraction — 2026-12-09';source_file=$sourceRelative;source_original_path='D:/Saved Games/download/Bảng thiết kế NPC Khách Vãng Lai.png';source_sha256=$sourceHash;source_dimensions=@(1536,1024);source_pixel_format='PNG / opaque Format24bppRgb / baked checkerboard';source_analysis='StartAgain_Assets/09_Reports/official_walk_in_customer_image_analysis_before_extraction.md';palette_samples='StartAgain_Assets/07_Processed_Assets/walk_in_customer_official_source_working/walk_in_customer_official_palette_samples.json';contact_sheets=$contactSheets;processing_script='StartAgain_Assets/07_Processed_Assets/walk_in_customer_official_source_working/extract_walk_in_customer_official_assets.ps1';segmentation_parameters=@{minimum_channel=150;maximum_channel_chroma=16;background_connectivity='4-connected perimeter flood';character_foreground_connectivity='8-connected largest component';detached_effect_policy='largest character component retained for expression portraits';props_and_vfx_policy='largest connected item component retained for props; all remaining source components retained for effect icons'};overall_status='REVIEW';asset_set_counts=@{dialogue_portraits=9;turnaround_cutouts=4;additional_pose_cutouts=3;prop_cutouts=5;vfx_icon_cutouts=5;opaque_reference_panels=7;total=$manifestAssets.Count};assets=@($manifestAssets)}
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$manifest|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $manifestPath -Encoding UTF8
$source.Dispose()
Write-Output ('Manifest: '+$manifestPath)
Write-Output ('Palette swatches sampled: '+$swatches.Count+'; printed labels preserved separately from raster samples')
Write-Output ('Assets: '+$manifestAssets.Count+'; contact sheets: '+$contactSpecs.Count)










