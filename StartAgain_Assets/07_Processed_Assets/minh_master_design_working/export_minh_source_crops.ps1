Add-Type -AssemblyName System.Drawing
$ErrorActionPreference='Stop'
<<<<<<< HEAD
$projectRoot=(Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
$outputRoot=Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative='assets/characters/player/concept/minh_master_design.png'
$sourcePath=Join-Path $projectRoot ($sourceRelative.Replace('/','\'))
if (-not (Test-Path -LiteralPath $sourcePath -PathType Leaf)) { throw "Legacy source unavailable: $sourcePath. This historical extraction requires its original board." }
=======
$projectRoot='D:\Du_an_Start_Again_devteam\Start_Again'
$outputRoot=Join-Path $projectRoot 'StartAgain_Assets'
$sourceRelative='assets/characters/player/concept/minh_master_design.png'
$sourcePath=Join-Path $projectRoot ($sourceRelative.Replace('/','\'))
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$portraitDir=Join-Path $outputRoot '01_Character_Portraits\Minh'
$expressionDir=Join-Path $outputRoot '02_Character_Expressions\Minh'
$legacyManifestDir=Join-Path $outputRoot '09_Reports\legacy'
$workDir=Join-Path $outputRoot '07_Processed_Assets\minh_master_design_working'
$regionDir=Join-Path $workDir 'source_regions'
$contactDir=Join-Path $outputRoot '08_Contact_Sheets\Minh'
New-Item -ItemType Directory -Force -Path $portraitDir,$expressionDir,$legacyManifestDir,$contactDir | Out-Null
$source=[System.Drawing.Bitmap]::new($sourcePath)
$sourceHash=(Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash

$regions=@(
  @{x=794;y=208;w=112;h=160;name='neutral';index=1;description='Relaxed eyes and closed mouth'},
  @{x=902;y=208;w=112;h=160;name='smiling_closed_eyes';index=2;description='Closed smiling eyes and open smile'},
  @{x=1010;y=208;w=112;h=160;name='surprised';index=3;description='Raised eyes and small open mouth'},
  @{x=1132;y=208;w=98;h=160;name='annoyed';index=4;description='Angled brows and tense mouth'},
  @{x=794;y=356;w=112;h=160;name='neutral_wide_eyes';index=5;description='Open eyes and closed mouth'},
  @{x=902;y=356;w=112;h=160;name='curious_open_mouth';index=6;description='Raised brow and open mouth'},
  @{x=1020;y=356;w=98;h=160;name='eyes_closed';index=7;description='Closed eyes and small mouth'},
  @{x=1128;y=356;w=96;h=160;name='shocked_wide_eyes';index=8;description='Wide eyes and open mouth'}
)
$assets=[System.Collections.Generic.List[object]]::new()
$contactItems=[System.Collections.Generic.List[object]]::new()

foreach($region in $regions){
  $rect=[System.Drawing.Rectangle]::new([int]$region.x,[int]$region.y,[int]$region.w,[int]$region.h)
  $crop=$source.Clone($rect,[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $name=('character_minh_bustup_expression_{0:D2}_{1}_source_crop.png' -f $region.index,$region.name)
  $outPath=Join-Path $expressionDir $name
  $crop.Save($outPath,[System.Drawing.Imaging.ImageFormat]::Png)
  $assets.Add([ordered]@{
    asset_id=('MINH-BUST-SOURCE-{0:D2}' -f $region.index)
    asset_name=$name
    asset_type='bust-up expression source crop'
    source_file=$sourceRelative
    source_dimensions=@(1254,1254)
    source_region=@{x=[int]$region.x;y=[int]$region.y;width=[int]$region.w;height=[int]$region.h}
    output_file=('StartAgain_Assets/02_Character_Expressions/Minh/'+$name)
    output_dimensions=@([int]$region.w,[int]$region.h)
    transparency='Opaque RGB; source board background retained'
    extraction_method='Native-size rectangular crop only; original source pixels kept; no resampling'
    processing_history=@('Read canonical flattened source PNG','Cropped the visible expression region at source coordinates','Retained source background, clothing pixels, and any overlapping source annotations','No alpha masking, redraw, inpainting, recolor, or resize')
    quality_status='REVIEW'
    known_limitations='Opaque paper background remains. Source emotion marks are retained if they touch or overlap the character; the crop is not a transparent production portrait.'
    observed_expression=$region.description
  })
  $contactItems.Add([PSCustomObject]@{path=$outPath;label=$name;sourceRegion=('x{0}, y{1}, {2}x{3}' -f $region.x,$region.y,$region.w,$region.h);outSize=('{0}x{1}' -f $region.w,$region.h);status='REVIEW · opaque crop; source backdrop retained';kind='expression'})
  $crop.Dispose()
}

# Reuse the already-created exact crop. It is intentionally opaque and visibly composited.
$compositeName='character_minh_halfbody_composite_crop.png'
$compositePath=Join-Path $portraitDir $compositeName
if(Test-Path -LiteralPath $compositePath){
  $composite=[System.Drawing.Bitmap]::new($compositePath)
  $assets.Add([ordered]@{
    asset_id='MINH-BUST-COMPOSITE'
    asset_name=$compositeName
    asset_type='half-body composite crop'
    source_file=$sourceRelative
    source_dimensions=@(1254,1254)
    source_region=@{x=18;y=736;width=354;height=480}
    output_file=('StartAgain_Assets/01_Character_Portraits/Minh/'+$compositeName)
    output_dimensions=@($composite.Width,$composite.Height)
    transparency='Opaque RGB; original village background retained'
    extraction_method='Native-size rectangular crop only'
    processing_history=@('Read canonical flattened source PNG','Cropped portrait and its existing village background','No mask, redraw, inpainting, recolor, or resize')
    quality_status='REVIEW'
    known_limitations='The portrait is embedded over the village background and cropped by the source composition at the bottom; not a transparent standalone character.'
    observed_expression='Source expression preserved as shown'
  })
  $contactItems.Add([PSCustomObject]@{path=$compositePath;label=$compositeName;sourceRegion='x18, y736, 354x480';outSize='354x480';status='REVIEW · opaque composite';kind='composite'})
  $composite.Dispose()
}else{
  $assets.Add([ordered]@{
    asset_id='MINH-BUST-COMPOSITE'
    asset_name=$compositeName
    asset_type='half-body composite crop'
    source_file=$sourceRelative
    source_dimensions=@(1254,1254)
    source_region=@{x=18;y=736;width=354;height=480}
    output_file=$null
    output_dimensions=@()
    quality_status='UNAVAILABLE'
    known_limitations='No exported composite file exists. This legacy script leaves the missing asset unavailable and does not recreate it.'
  })
}

$manifest=[ordered]@{
  manifest_version='1.0'
  project='START AGAIN'
  extraction_batch='Minh source crops — 2026-12-08'
  analysis_report='StartAgain_Assets/09_Reports/asset_analysis_before_extraction.md'
  contact_sheet='StartAgain_Assets/08_Contact_Sheets/Minh/character_minh_source_portraits_contact_sheet.png'
  processing_script='StartAgain_Assets/07_Processed_Assets/minh_master_design_working/export_minh_source_crops.ps1'
  source_file=$sourceRelative
  source_sha256=$sourceHash
  source_dimensions=@(1254,1254)
  source_is_opaque_rgb=$true
  overall_quality_status='REVIEW'
  overall_limitation='All exported portraits are opaque source crops; the flattened design board does not provide clean transparent dialogue portraits.'
  assets=@($assets)
}
$manifest | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $legacyManifestDir 'asset_manifest_minh_early_source_crops_v01.json') -Encoding UTF8

# Review sheet uses nearest-neighbor previews; exported crop files remain untouched at source dimensions.
$cols=3;$cellW=360;$cellH=432;$margin=12;$rows=[int][Math]::Ceiling($contactItems.Count/$cols)
$sheet=[System.Drawing.Bitmap]::new(($cols*$cellW+($cols+1)*$margin),($rows*$cellH+($rows+1)*$margin),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g=[System.Drawing.Graphics]::FromImage($sheet);$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'));$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor;$g.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
$cardBrush=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'))
$inkBrush=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'))
$pen=[System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml('#A6A298'),1)
$titleFont=[System.Drawing.Font]::new('Arial',8,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
$smallFont=[System.Drawing.Font]::new('Arial',9,[System.Drawing.FontStyle]::Regular,[System.Drawing.GraphicsUnit]::Pixel)
for($i=0;$i -lt $contactItems.Count;$i++){
  $item=$contactItems[$i];$col=$i%$cols;$row=[int][Math]::Floor($i/$cols);$x=$margin+$col*($cellW+$margin);$y=$margin+$row*($cellH+$margin)
  $g.FillRectangle($cardBrush,$x,$y,$cellW,$cellH);$g.DrawRectangle($pen,$x,$y,$cellW-1,$cellH-1)
  $displayLabel=$item.label.Replace('_source_crop.png',"`n_source_crop.png")
  $g.DrawString($displayLabel,$titleFont,$inkBrush,[System.Drawing.RectangleF]::new($x+8,$y+4,$cellW-16,22))
  $img=[System.Drawing.Bitmap]::new($item.path)
  if($item.kind -eq 'composite'){$dw=[int][Math]::Floor($img.Width/2);$dh=[int][Math]::Floor($img.Height/2)}else{$dw=$img.Width*2;$dh=$img.Height*2}
  $dx=$x+[int][Math]::Floor(($cellW-$dw)/2);$dy=$y+24+[int][Math]::Floor((320-$dh)/2)
  $g.DrawImage($img,[System.Drawing.Rectangle]::new($dx,$dy,$dw,$dh));$img.Dispose()
  $g.DrawString('Source: minh_master_design.png · 1254x1254',$smallFont,$inkBrush,$x+8,$y+354)
  $g.DrawString(('Region: '+$item.sourceRegion),$smallFont,$inkBrush,$x+8,$y+368)
  $g.DrawString(('Output: '+$item.outSize),$smallFont,$inkBrush,$x+8,$y+382)
  $g.DrawString(('Status: '+$item.status),$smallFont,$inkBrush,$x+8,$y+396)
}
$contactPath=Join-Path $contactDir 'character_minh_source_portraits_contact_sheet.png'
$sheet.Save($contactPath,[System.Drawing.Imaging.ImageFormat]::Png)
$titleFont.Dispose();$smallFont.Dispose();$inkBrush.Dispose();$cardBrush.Dispose();$pen.Dispose();$g.Dispose();$sheet.Dispose();$source.Dispose()

$refs=[ordered]@{
  source_references=@(@{path=$sourceRelative;sha256=$sourceHash;dimensions=@(1254,1254);note='Canonical source; original remains unchanged.'})
  inventory='StartAgain_Assets/09_Reports/source_image_inventory.csv'
  processing_script='StartAgain_Assets/07_Processed_Assets/minh_master_design_working/export_minh_source_crops.ps1'
}
$refs | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $legacyManifestDir 'source_reference_manifest_minh_master_design_v01.json') -Encoding UTF8
Write-Output ('Wrote 8 opaque native-size expression crops and one composite portrait crop.')
Write-Output ('Manifest: '+(Join-Path $portraitDir 'asset_manifest.json'))
Write-Output ('Contact sheet: '+$contactPath)


