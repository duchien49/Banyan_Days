Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
<<<<<<< HEAD
$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
=======
$projectRoot = 'D:\Du_an_Start_Again_devteam\Start_Again'
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
$root = Join-Path $projectRoot 'StartAgain_Assets'
$sourcePath = Join-Path $root '00_Source_References\Minh\minh_official_sprite_board_2026-12-08.png'
$sourceRelative = 'StartAgain_Assets/00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png'
$contactRoot = Join-Path $root '08_Contact_Sheets\Minh'
$source = [System.Drawing.Bitmap]::new($sourcePath)
$sourceHash = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash

# Exact source-panel crops only. These are opaque review references, not runtime art.
$panels = @(
  @{ id='MINH-REF-TURNAROUND-01'; name='character_minh_turnaround_reference_v01.png'; type='turnaround reference panel'; folder='03_Character_Sprites\Minh'; sheet='minh_turnaround_reference_v01.png'; x=19; y=14; w=728; h=337; title='Minh — turnaround reference'; note='Four views remain in the original labeled panel. Individual transparent views are not included in this panel crop.' },
  @{ id='MINH-REF-ANIMATION-01'; name='character_minh_animation_rows_reference_v01.png'; type='animation examples reference panel'; folder='03_Character_Sprites\Minh'; sheet='minh_animation_reference_rows_v01.png'; x=468; y=364; w=752; h=636; title='Minh — animation examples'; note='Nine labeled rows and seven visible poses per row remain as supplied. Frame bounds, pivots, cadence, and runtime frame sizes are unspecified.' },
  @{ id='MINH-REF-POSES-01'; name='character_minh_additional_poses_reference_v01.png'; type='additional poses reference panel'; folder='03_Character_Sprites\Minh'; sheet='minh_additional_poses_reference_v01.png'; x=1217; y=364; w=301; h=349; title='Minh — additional poses'; note='Six source poses stay together in the original labeled panel; no new pose or animation timing inferred.' },
  @{ id='MINH-REF-PALETTE-01'; name='reference_minh_color_palette_source_panel.png'; type='color palette reference panel'; folder='07_Processed_Assets\Minh'; sheet='minh_palette_reference_v01.png'; x=19; y=364; w=441; h=176; title='Minh — source palette'; note='Swatches are preserved as source pixels. No hex values inferred from this flattened reference.' },
  @{ id='MINH-REF-PROPS-01'; name='prop_minh_items_reference_v01.png'; type='props and items reference panel'; folder='05_Scene_Elements\Minh'; sheet='minh_props_items_reference_v01.png'; x=1217; y=722; w=301; h=161; title='Minh — props / items'; note='Eight small source icons remain in the supplied labeled panel; individual transparent exports are not asserted.' },
  @{ id='MINH-REF-VFX-01'; name='vfx_minh_effects_reference_v01.png'; type='visual effects reference panel'; folder='05_Scene_Elements\Minh'; sheet='minh_vfx_reference_v01.png'; x=1217; y=890; w=301; h=110; title='Minh — VFX / effects'; note='Six small effects remain in the supplied labeled panel; effects touching busts were excluded from expression cutouts when detached.' }
)
$manifestPath = Join-Path $root '01_Character_Portraits\Minh\asset_manifest.json'
$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
$newAssets = [System.Collections.Generic.List[object]]::new()

foreach ($panel in $panels) {
  $assetDirectory = Join-Path $root $panel.folder
  New-Item -ItemType Directory -Force -Path $assetDirectory | Out-Null
  $outputPath = Join-Path $assetDirectory $panel.name
  $crop = $source.Clone([System.Drawing.Rectangle]::new($panel.x, $panel.y, $panel.w, $panel.h), [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $crop.Save($outputPath, [System.Drawing.Imaging.ImageFormat]::Png)

  $asset = [ordered]@{
    asset_id = $panel.id
    asset_name = $panel.name
    asset_type = $panel.type
    source_file = $sourceRelative
    source_dimensions = @(1536, 1024)
    source_region = @{ x=$panel.x; y=$panel.y; width=$panel.w; height=$panel.h }
    output_file = ($outputPath.Substring($projectRoot.Length + 1).Replace('\', '/'))
    output_dimensions = @($panel.w, $panel.h)
    transparency = 'None; source checkerboard and panel content preserved as opaque RGB'
    extraction_method = 'Native-size rectangular crop; source pixels kept unchanged; no segmentation, redraw, recolor, or resampling'
    processing_history = @('Cropped from the byte-identical archived official Minh source', 'Saved native-size PNG reference crop')
    quality_status = 'REVIEW'
    known_limitations = $panel.note
  }
  $newAssets.Add([PSCustomObject]$asset)

  # Per-category contact sheet with the source region and output metadata.
  $sheetW = 960; $sheetH = 760; $margin = 20; $headerH = 86; $footerH = 98
  $sheet = [System.Drawing.Bitmap]::new($sheetW, $sheetH, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [System.Drawing.Graphics]::FromImage($sheet)
  $g.Clear([System.Drawing.ColorTranslator]::FromHtml('#E6DED0'))
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $card = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F5F0E6'))
  $ink = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#263238'))
  $titleFont = [System.Drawing.Font]::new('Arial', 24, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
  $bodyFont = [System.Drawing.Font]::new('Arial', 17, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
  $g.FillRectangle($card, $margin, $margin, $sheetW - 2*$margin, $sheetH - 2*$margin)
  $g.DrawString($panel.title, $titleFont, $ink, $margin + 18, $margin + 12)
  $availableW = $sheetW - 2*$margin - 36
  $availableH = $sheetH - 2*$margin - $headerH - $footerH - 16
  $scale = [Math]::Min($availableW / $panel.w, $availableH / $panel.h)
  $drawW = [Math]::Max(1, [int][Math]::Round($panel.w * $scale))
  $drawH = [Math]::Max(1, [int][Math]::Round($panel.h * $scale))
  $preview = [System.Drawing.Bitmap]::new($outputPath)
  $drawX = [int](($sheetW - $drawW) / 2)
  $drawY = $margin + $headerH + [int](($availableH - $drawH) / 2)
  $g.DrawImage($preview, [System.Drawing.Rectangle]::new($drawX, $drawY, $drawW, $drawH))
  $metaY = $sheetH - $margin - $footerH + 4
  $g.DrawString(('Source: official Minh board · 1536x1024 · SHA-256 ' + $sourceHash.Substring(0, 12) + '…'), $bodyFont, $ink, $margin + 18, $metaY)
  $g.DrawString(('Region: x=' + $panel.x + ', y=' + $panel.y + ', ' + $panel.w + 'x' + $panel.h + ' · Output: ' + $panel.w + 'x' + $panel.h + ' · Status: REVIEW'), $bodyFont, $ink, $margin + 18, $metaY + 24)
  $g.DrawString($panel.note, $bodyFont, $ink, [System.Drawing.RectangleF]::new($margin + 18, $metaY + 48, $sheetW - 2*$margin - 36, 44))
  $sheetPath = Join-Path $contactRoot $panel.sheet
  $sheet.Save($sheetPath, [System.Drawing.Imaging.ImageFormat]::Png)
  $preview.Dispose(); $titleFont.Dispose(); $bodyFont.Dispose(); $ink.Dispose(); $card.Dispose(); $g.Dispose(); $sheet.Dispose(); $crop.Dispose()
  Write-Output ('Created ' + $asset.output_file + ' and ' + ('StartAgain_Assets/08_Contact_Sheets/Minh/' + $panel.sheet))
}

$manifest.assets = @($manifest.assets) + @($newAssets)
$manifest.overall_status = 'REVIEW'
$manifest | ConvertTo-Json -Depth 16 | Set-Content -LiteralPath $manifestPath -Encoding UTF8
$source.Dispose()



