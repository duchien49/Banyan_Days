param([string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot))

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$sourceDir = Join-Path $ProjectRoot 'StartAgain_Assets/01_Character_Portraits'
$outputDir = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/05_PROCESSING_WORKSPACE/portrait_edge_review_v02'
[void][IO.Directory]::CreateDirectory($outputDir)
$records = @()
foreach ($file in Get-ChildItem $sourceDir -Recurse -Filter '*_official_v01.png' | Sort-Object FullName) {
    $sourceHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    $reviewedHashes = @{
        Thu = '4874c6fac66c8f2f2f90df4467fdc07f262538d20d395c84a06dc6410e2c8db0'
        Hanh = 'f6ab2f9787f990feea56c29ec0c75fc8922fd445a99ac76e03b24bb89bfd5baa'
        Walk_In_Customer = '2b88781a21332c211a67f6b4c7896af66eb64708c51eb86941afe0c2fe6c6538'
    }
    if ($reviewedHashes.ContainsKey($file.Directory.Name) -and $sourceHash -ne $reviewedHashes[$file.Directory.Name]) {
        throw "Source changed. Review the hair regions again before processing $($file.FullName)"
    }
    $src = [Drawing.Bitmap]::new($file.FullName)
    $dst = [Drawing.Bitmap]::new($src.Width, $src.Height, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
    try {
        $w = $src.Width; $h = $src.Height
        $clear = [bool[]]::new($w*$h); $candidate = [bool[]]::new($w*$h)
        # Only pale, nearly neutral pixels in the upper part can be removed.
        # This limits the risk to light shirts and facial highlights.
        for ($y=0; $y -lt $h; $y++) {
            for ($x=0; $x -lt $w; $x++) {
                $p = $src.GetPixel($x,$y); $i = $y*$w+$x
                $dst.SetPixel($x,$y,$p)
                $clear[$i] = $p.A -eq 0
                $lo = [Math]::Min($p.R,[Math]::Min($p.G,$p.B))
                $hi = [Math]::Max($p.R,[Math]::Max($p.G,$p.B))
                $candidate[$i] = $y -lt [int]($h*0.60) -and $p.A -gt 0 -and $lo -ge 175 -and ($hi-$lo) -le 18
            }
        }
        $queue = [Collections.Generic.Queue[int]]::new()
        for ($i=0; $i -lt $clear.Length; $i++) { if ($clear[$i]) { $queue.Enqueue($i) } }
        $removed = 0
        while ($queue.Count -gt 0) {
            $i = $queue.Dequeue(); $x = $i % $w; $y = [int][Math]::Floor($i/[double]$w)
            foreach ($delta in @(-1,1,-$w,$w)) {
                $n = $i+$delta
                if ($n -lt 0 -or $n -ge $clear.Length) { continue }
                if (($delta -eq -1 -and $x -eq 0) -or ($delta -eq 1 -and $x -eq $w-1)) { continue }
                if ($candidate[$n] -and -not $clear[$n]) {
                    $clear[$n] = $true; $queue.Enqueue($n); $removed++
                    $nx = $n % $w; $ny = [int][Math]::Floor($n/[double]$w)
                    $dst.SetPixel($nx,$ny,[Drawing.Color]::Transparent)
                }
            }
        }
        # Some flattened checkerboards survive inside enclosed hair loops.
        # Remove only small neutral components near the cutout edge, outside
        # the central face area. Everything else is left for manual review.
        $seen = [bool[]]::new($w*$h)
        $neutral = [bool[]]::new($w*$h)
        for ($y=0; $y -lt [int]($h*0.60); $y++) {
            for ($x=0; $x -lt $w; $x++) {
                $p = $dst.GetPixel($x,$y)
                $lo = [Math]::Min($p.R,[Math]::Min($p.G,$p.B))
                $hi = [Math]::Max($p.R,[Math]::Max($p.G,$p.B))
                $neutral[$y*$w+$x] = $p.A -gt 0 -and $lo -ge 175 -and ($hi-$lo) -le 18
            }
        }
        $enclosedRemoved = 0
        for ($start=0; $start -lt $neutral.Length; $start++) {
            if (-not $neutral[$start] -or $seen[$start]) { continue }
            $component = [Collections.Generic.List[int]]::new()
            $queue.Enqueue($start); $seen[$start] = $true
            $nearEdge = $false; $sumX = 0; $sumY = 0
            while ($queue.Count -gt 0) {
                $i = $queue.Dequeue(); $component.Add($i)
                $x = $i % $w; $y = [int][Math]::Floor($i/[double]$w)
                $sumX += $x; $sumY += $y
                if (-not $nearEdge) {
                    for ($dy=-18; $dy -le 18 -and -not $nearEdge; $dy++) {
                        for ($dx=-18; $dx -le 18; $dx++) {
                            $nx=$x+$dx; $ny=$y+$dy
                            if ($nx -ge 0 -and $ny -ge 0 -and $nx -lt $w -and $ny -lt $h -and $clear[$ny*$w+$nx]) { $nearEdge=$true; break }
                        }
                    }
                }
                foreach ($delta in @(-1,1,-$w,$w)) {
                    $n=$i+$delta
                    if ($n -lt 0 -or $n -ge $neutral.Length -or ($delta -eq -1 -and $x -eq 0) -or ($delta -eq 1 -and $x -eq $w-1)) { continue }
                    if ($neutral[$n] -and -not $seen[$n]) { $seen[$n]=$true; $queue.Enqueue($n) }
                }
            }
            $cx=$sumX/[double]$component.Count; $cy=$sumY/[double]$component.Count
            if ($nearEdge -and $component.Count -ge 3 -and $component.Count -le 1000 -and
                ($cx -lt $w*0.25 -or $cx -gt $w*0.75 -or $cy -lt $h*0.20)) {
                foreach ($i in $component) {
                    $dst.SetPixel(($i % $w),([int][Math]::Floor($i/[double]$w)),[Drawing.Color]::Transparent)
                    $enclosedRemoved++
                }
            }
        }
        # Reviewed hair-loop regions in the native source crops. Only neutral
        # pale pixels are removed, leaving colored hair and skin untouched.
        $hairRegions = @{
            Thu = @(@(46,161,69,192),@(284,117,292,150))
            Hanh = @(@(315,80,325,111),@(83,213,107,229),@(288,41,305,59),@(50,164,53,188))
            Walk_In_Customer = @(@(70,98,89,140),@(46,187,59,217),@(298,56,313,79))
        }
        foreach ($region in $hairRegions[$file.Directory.Name]) {
            for ($y=$region[1]; $y -le $region[3] -and $y -lt $h; $y++) {
                for ($x=$region[0]; $x -le $region[2] -and $x -lt $w; $x++) {
                    $p=$dst.GetPixel($x,$y)
                    $lo=[Math]::Min($p.R,[Math]::Min($p.G,$p.B))
                    $hi=[Math]::Max($p.R,[Math]::Max($p.G,$p.B))
                    if ($p.A -gt 0 -and $lo -ge 175 -and ($hi-$lo) -le 18) {
                        $dst.SetPixel($x,$y,[Drawing.Color]::Transparent)
                        $enclosedRemoved++
                    }
                }
            }
        }
        $name = $file.Name -replace '_official_v01\.png$','_edge_review_v02.png'
        $out = Join-Path $outputDir $name
        $dst.Save($out,[Drawing.Imaging.ImageFormat]::Png)
        $identity = Get-Content -Raw (Join-Path $file.Directory.FullName 'asset_manifest.json') | ConvertFrom-Json
        $characterId = if ($identity.character_id) { $identity.character_id } else { 'player_minh' }
        $records += [pscustomobject]@{
            character_id = $characterId
            source = $file.FullName.Substring($ProjectRoot.Length+1).Replace('\','/')
            output = $out.Substring($ProjectRoot.Length+1).Replace('\','/')
            width = $w; height = $h; removed_pixels = $removed + $enclosedRemoved
            source_sha256 = $sourceHash
            output_sha256 = (Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash.ToLowerInvariant()
            status = 'REVIEW'
        }
    } finally { $dst.Dispose(); $src.Dispose() }
}
$records | ConvertTo-Json -Depth 5 | Set-Content (Join-Path $outputDir 'manifest.json') -Encoding utf8
$sheetDir = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/07_CONTACT_SHEETS'
[void][IO.Directory]::CreateDirectory($sheetDir)
$sheet = [Drawing.Bitmap]::new(840,([Math]::Max(1,$records.Count)*480))
$g = [Drawing.Graphics]::FromImage($sheet)
$font = [Drawing.Font]::new('Segoe UI',12)
try {
    $g.Clear([Drawing.Color]::FromArgb(38,48,61))
    $g.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
    for ($j=0; $j -lt $records.Count; $j++) {
        $r=$records[$j]; $top=$j*480
        for ($side=0; $side -lt 2; $side++) {
            $path = if ($side -eq 0) { $r.source } else { $r.output }
            $img = [Drawing.Bitmap]::new((Join-Path $ProjectRoot $path))
            try {
                $g.DrawImageUnscaled($img, ($side*420+10), ($top+30))
                $label = if ($side -eq 0) { "$($r.character_id) / original" } else { "$($r.character_id) / review v02" }
                $g.DrawString($label,$font,[Drawing.Brushes]::White,[single]($side*420+10),[single]($top+4))
            } finally { $img.Dispose() }
        }
    }
    $sheet.Save((Join-Path $sheetDir 'portrait_edge_comparison_v02.png'),[Drawing.Imaging.ImageFormat]::Png)
} finally { $font.Dispose(); $g.Dispose(); $sheet.Dispose() }
Write-Output "Created $($records.Count) review portraits; originals preserved."
