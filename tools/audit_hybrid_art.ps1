param(
    [string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$library = Join-Path $ProjectRoot 'StartAgain_Assets'
$pipeline = Join-Path $ProjectRoot 'StartAgain_ArtPipeline'
$reportDir = Join-Path $pipeline '09_QA_REPORTS'
$sheetDir = Join-Path $pipeline '07_CONTACT_SHEETS'
[void][IO.Directory]::CreateDirectory($reportDir)
[void][IO.Directory]::CreateDirectory($sheetDir)
$portraitFiles = @(Get-ChildItem (Join-Path $library '01_Character_Portraits') -Recurse -Filter '*.png' | Sort-Object FullName)
$expressionFiles = @(Get-ChildItem (Join-Path $library '02_Character_Expressions') -Recurse -Filter '*.png' | Sort-Object FullName)
$results = @()
foreach ($file in @($portraitFiles) + @($expressionFiles)) {
    $bitmap = [Drawing.Bitmap]::new($file.FullName)
    try {
        $transparent = 0; $partial = 0; $opaque = 0; $edgePale = 0
        $minX = $bitmap.Width; $minY = $bitmap.Height; $maxX = -1; $maxY = -1
        for ($y = 0; $y -lt $bitmap.Height; $y++) {
            for ($x = 0; $x -lt $bitmap.Width; $x++) {
                $p = $bitmap.GetPixel($x, $y)
                if ($p.A -eq 0) { $transparent++; continue }
                if ($p.A -eq 255) { $opaque++ } else { $partial++ }
                $minX = [Math]::Min($minX, $x); $minY = [Math]::Min($minY, $y)
                $maxX = [Math]::Max($maxX, $x); $maxY = [Math]::Max($maxY, $y)
                # A review signal only. Pale clothing can legitimately meet transparency.
                if ($p.R -ge 175 -and $p.G -ge 175 -and $p.B -ge 175 -and
                    ([Math]::Max($p.R, [Math]::Max($p.G, $p.B)) - [Math]::Min($p.R, [Math]::Min($p.G, $p.B))) -le 18) {
                    $nearClear = $false
                    foreach ($d in @(@(-1,0),@(1,0),@(0,-1),@(0,1))) {
                        $nx = $x + $d[0]; $ny = $y + $d[1]
                        if ($nx -ge 0 -and $ny -ge 0 -and $nx -lt $bitmap.Width -and $ny -lt $bitmap.Height -and $bitmap.GetPixel($nx,$ny).A -eq 0) { $nearClear = $true; break }
                    }
                    if ($nearClear) { $edgePale++ }
                }
            }
        }
        $results += [pscustomobject]@{
            path = $file.FullName.Substring($ProjectRoot.Length + 1).Replace('\','/')
            category = if ($file.Name -like '*reference*') { 'reference_sheet' } elseif ($file.Name -like '*source_crop*') { 'legacy_crop' } elseif ($file.Directory.Parent.Name -eq '01_Character_Portraits') { 'portrait' } else { 'expression' }
            width = $bitmap.Width; height = $bitmap.Height
            transparent_pixels = $transparent; partial_alpha_pixels = $partial; opaque_pixels = $opaque
            pale_edge_pixels = $edgePale
            visible_bounds = if ($maxX -ge 0) { "$minX,$minY,$maxX,$maxY" } else { 'empty' }
            sha256 = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
            status = if ($opaque + $partial -eq 0) { 'FAILED' } else { 'REVIEW' }
        }
    } finally { $bitmap.Dispose() }
}
$results | Export-Csv (Join-Path $reportDir 'portrait_alpha_audit.csv') -NoTypeInformation -Encoding UTF8

# Paired light/dark backgrounds expose fringe and holes without changing source pixels.
$cellW = 420; $cellH = 470; $cols = 2
$rows = [Math]::Max(1, [int][Math]::Ceiling($portraitFiles.Count / [double]$cols))
$sheet = [Drawing.Bitmap]::new(($cellW * $cols * 2), ($cellH * $rows))
$g = [Drawing.Graphics]::FromImage($sheet)
$font = [Drawing.Font]::new('Segoe UI', 10)
try {
    $g.Clear([Drawing.Color]::White)
    $g.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
    for ($i = 0; $i -lt $portraitFiles.Count; $i++) {
        $src = [Drawing.Bitmap]::new($portraitFiles[$i].FullName)
        try {
            for ($b = 0; $b -lt 2; $b++) {
                $left = (($i % $cols) * 2 + $b) * $cellW
                $top = [int][Math]::Floor($i / [double]$cols) * $cellH
                $color = if ($b -eq 0) { [Drawing.Color]::FromArgb(242,235,220) } else { [Drawing.Color]::FromArgb(38,48,61) }
                $brush = [Drawing.SolidBrush]::new($color)
                try { $g.FillRectangle($brush,$left,$top,$cellW,$cellH) } finally { $brush.Dispose() }
                $w = $src.Width; $h = $src.Height
                $g.DrawImageUnscaled($src, ($left + [int](($cellW-$w)/2)), ($top+24))
                $g.DrawString(($portraitFiles[$i].Directory.Name + ' / ' + $(if ($b -eq 0) {'light'} else {'dark'})), $font, [Drawing.Brushes]::Gray, [single]($left+5), [single]($top+3))
            }
        } finally { $src.Dispose() }
    }
    $sheet.Save((Join-Path $sheetDir 'portrait_light_dark_review_v01.png'), [Drawing.Imaging.ImageFormat]::Png)
} finally { $font.Dispose(); $g.Dispose(); $sheet.Dispose() }

# Official expression crops, at native size, grouped by character.
$groups = @($expressionFiles | Where-Object { $_.Name -like '*official_v01.png' } | Group-Object { $_.Directory.Name } | Sort-Object Name)
$cellW=190; $cellH=205; $cols=8
$sheet=[Drawing.Bitmap]::new(($cellW*$cols),($cellH*[Math]::Max(1,$groups.Count)))
$g=[Drawing.Graphics]::FromImage($sheet)
$font=[Drawing.Font]::new('Segoe UI',9)
try {
    $g.Clear([Drawing.Color]::FromArgb(38,48,61))
    for ($row=0; $row -lt $groups.Count; $row++) {
        $files=@($groups[$row].Group | Sort-Object Name)
        if ($files.Count -gt $cols) { throw 'Expression grid needs more columns' }
        for ($col=0; $col -lt $files.Count; $col++) {
            $img=[Drawing.Bitmap]::new($files[$col].FullName)
            try {
                $x=$col*$cellW; $y=$row*$cellH
                $g.DrawString(($groups[$row].Name + ' / ' + ('{0:D2}' -f ($col+1))),$font,[Drawing.Brushes]::White,[single]($x+4),[single]($y+2))
                $g.DrawImageUnscaled($img,($x+[int](($cellW-$img.Width)/2)),($y+25))
            } finally { $img.Dispose() }
        }
    }
    $sheet.Save((Join-Path $sheetDir 'expression_review_native_v01.png'),[Drawing.Imaging.ImageFormat]::Png)
} finally { $font.Dispose(); $g.Dispose(); $sheet.Dispose() }
Write-Output "Audited $($results.Count) portraits and expressions. Visual review remains required."
