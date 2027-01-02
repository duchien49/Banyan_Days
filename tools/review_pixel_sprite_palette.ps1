param([string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot))

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$sourceDir = Join-Path $ProjectRoot 'assets/characters/spritesheets'
$outDir = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/05_PROCESSING_WORKSPACE/pixel_sprite_review_v02'
$sheetDir = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/07_CONTACT_SHEETS'
[void][IO.Directory]::CreateDirectory($outDir)
[void][IO.Directory]::CreateDirectory($sheetDir)
$specs = @(
    @{ name='sa_chr_minh_idle_mvp.png'; shirt='477C78'; target='EADEDA'; id='player_minh' },
    @{ name='sa_chr_minh_walk_mvp.png'; shirt='477C78'; target='EADEDA'; id='player_minh' },
    @{ name='sa_chr_minh_interact_mvp.png'; shirt='477C78'; target='EADEDA'; id='player_minh' },
    @{ name='sa_chr_thu_idle_mvp.png'; shirt='B85C45'; target='788264'; id='npc_thu' },
    @{ name='sa_chr_thu_talk_mvp.png'; shirt='B85C45'; target='788264'; id='npc_thu' }
)
$records = @()
foreach ($spec in $specs) {
    $source = Join-Path $sourceDir $spec.name
    $src = [Drawing.Bitmap]::new($source)
    $dst = [Drawing.Bitmap]::new($src.Width,$src.Height,[Drawing.Imaging.PixelFormat]::Format32bppArgb)
    try {
        if ($src.Width % 16 -ne 0 -or $src.Height -ne 96) { throw "Unexpected grid: $source" }
        $target = [Drawing.ColorTranslator]::FromHtml('#'+$spec.target)
        $changed=0
        for ($y=0; $y -lt $src.Height; $y++) {
            for ($x=0; $x -lt $src.Width; $x++) {
                $p=$src.GetPixel($x,$y)
                $originalArgb=$p.ToArgb()
                $hex='{0:X2}{1:X2}{2:X2}' -f $p.R,$p.G,$p.B
                if ($p.A -gt 0 -and $hex -eq $spec.shirt) {
                    $p=[Drawing.Color]::FromArgb($p.A,$target.R,$target.G,$target.B)
                }
                $localX=$x % 16; $localY=$y % 24
                $direction=[int][Math]::Floor($y / 24.0)
                if ($localY -ge 10 -and $localY -le 16 -and $localX -ge 4 -and $localX -le 11) {
                    if ($spec.id -eq 'player_minh' -and $hex -eq $spec.shirt) {
                        $strap = ($direction -eq 0 -and $localX -in @(4,11)) -or
                            ($direction -eq 1 -and $localX -eq 5) -or
                            ($direction -eq 2 -and $localX -eq 10) -or
                            ($direction -eq 3 -and $localX -ge 5 -and $localX -le 10)
                        if ($strap) { $p=[Drawing.ColorTranslator]::FromHtml('#404654') }
                    }
                    if ($spec.id -eq 'npc_thu' -and $hex -in @($spec.shirt,'F5F0E6')) {
                        $strapX=4+[int][Math]::Floor(($localY-10)/2.0)
                        if (($direction -eq 0 -or $direction -eq 3) -and $localX -eq $strapX) {
                            $p=[Drawing.ColorTranslator]::FromHtml('#76563F')
                        }
                    }
                }
                if ($p.ToArgb() -ne $originalArgb) { $changed++ }
                $dst.SetPixel($x,$y,$p)
            }
        }
        $name = $spec.name -replace '_mvp\.png$','_palette_review_v02.png'
        $out = Join-Path $outDir $name
        $dst.Save($out,[Drawing.Imaging.ImageFormat]::Png)
        $records += [pscustomobject]@{
            character_id=$spec.id
            source=$source.Substring($ProjectRoot.Length+1).Replace('\','/')
            output=$out.Substring($ProjectRoot.Length+1).Replace('\','/')
            width=$src.Width; height=$src.Height; frame_width=16; frame_height=24
            columns=[int]($src.Width/16); rows=4; row_order=@('down','left','right','up')
            changed_pixels=$changed; source_color=$spec.shirt; review_color=$spec.target
            source_sha256=(Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash.ToLowerInvariant()
            output_sha256=(Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash.ToLowerInvariant()
            status='REVIEW'
        }
    } finally { $dst.Dispose(); $src.Dispose() }
}
$records | ConvertTo-Json -Depth 5 | Set-Content (Join-Path $outDir 'manifest.json') -Encoding utf8

# Compare each frame at 4x nearest-neighbor scale.
$sheet=[Drawing.Bitmap]::new(760,($records.Count*420))
$g=[Drawing.Graphics]::FromImage($sheet)
$font=[Drawing.Font]::new('Segoe UI',10)
try {
    $g.Clear([Drawing.Color]::FromArgb(38,48,61))
    $g.InterpolationMode=[Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
    $g.PixelOffsetMode=[Drawing.Drawing2D.PixelOffsetMode]::Half
    for ($i=0; $i -lt $records.Count; $i++) {
        for ($side=0; $side -lt 2; $side++) {
            $r=$records[$i]; $path=if ($side -eq 0) { $r.source } else { $r.output }
            $img=[Drawing.Bitmap]::new((Join-Path $ProjectRoot $path))
            try {
                $left=$side*380+10; $top=$i*420
                $g.DrawString(($r.character_id + $(if ($side -eq 0) {' / original'} else {' / review'})), $font,[Drawing.Brushes]::White,[single]$left,[single]$top)
                $g.DrawImage($img,[Drawing.Rectangle]::new($left,($top+24),($img.Width*4),($img.Height*4)))
            } finally { $img.Dispose() }
        }
    }
    $sheet.Save((Join-Path $sheetDir 'pixel_sprite_palette_comparison_v02.png'),[Drawing.Imaging.ImageFormat]::Png)
} finally { $font.Dispose(); $g.Dispose(); $sheet.Dispose() }
Write-Output "Created $($records.Count) review sprite sheets."
