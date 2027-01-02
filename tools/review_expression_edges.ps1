param([string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot))

$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
$sourceDir=Join-Path $ProjectRoot 'StartAgain_Assets/02_Character_Expressions'
$outDir=Join-Path $ProjectRoot 'StartAgain_ArtPipeline/05_PROCESSING_WORKSPACE/expression_edge_review_v02'
$sheetDir=Join-Path $ProjectRoot 'StartAgain_ArtPipeline/07_CONTACT_SHEETS'
[void][IO.Directory]::CreateDirectory($outDir)
[void][IO.Directory]::CreateDirectory($sheetDir)
$groups=@(Get-ChildItem $sourceDir -Recurse -Filter '*official_v01.png' | Group-Object { $_.Directory.Name } | Sort-Object Name)
$records=@()
$sheet=[Drawing.Bitmap]::new(1520,([Math]::Max(1,$groups.Count)*205))
$g=[Drawing.Graphics]::FromImage($sheet)
$font=[Drawing.Font]::new('Segoe UI',9)
try {
    $g.Clear([Drawing.Color]::FromArgb(38,48,61))
    for ($row=0; $row -lt $groups.Count; $row++) {
        $files=@($groups[$row].Group | Sort-Object Name)
        if ($files.Count -gt 8) { throw 'Expression grid needs more columns' }
        for ($col=0; $col -lt $files.Count; $col++) {
            $file=$files[$col]
            $src=[Drawing.Bitmap]::new($file.FullName)
            $dst=[Drawing.Bitmap]::new($src.Width,$src.Height,[Drawing.Imaging.PixelFormat]::Format32bppArgb)
            try {
                $w=$src.Width; $h=$src.Height
                $neutral=[bool[]]::new($w*$h); $seen=[bool[]]::new($w*$h)
                for ($y=0; $y -lt $h; $y++) {
                    for ($x=0; $x -lt $w; $x++) {
                        $p=$src.GetPixel($x,$y); $dst.SetPixel($x,$y,$p)
                        $lo=[Math]::Min($p.R,[Math]::Min($p.G,$p.B))
                        $hi=[Math]::Max($p.R,[Math]::Max($p.G,$p.B))
                        $neutral[$y*$w+$x]=$y -lt $h*0.70 -and $p.A -gt 0 -and $lo -ge 175 -and ($hi-$lo) -le 18
                    }
                }
                $queue=[Collections.Generic.Queue[int]]::new(); $removed=0
                for ($start=0; $start -lt $neutral.Length; $start++) {
                    if (!$neutral[$start] -or $seen[$start]) { continue }
                    $component=[Collections.Generic.List[int]]::new()
                    $queue.Enqueue($start); $seen[$start]=$true
                    $sumX=0; $sumY=0
                    while ($queue.Count) {
                        $i=$queue.Dequeue(); $component.Add($i)
                        $x=$i % $w; $y=[int][Math]::Floor($i/[double]$w)
                        $sumX+=$x; $sumY+=$y
                        foreach ($delta in @(-1,1,-$w,$w)) {
                            $n=$i+$delta
                            if ($n -lt 0 -or $n -ge $neutral.Length -or ($delta -eq -1 -and $x -eq 0) -or ($delta -eq 1 -and $x -eq $w-1)) { continue }
                            if ($neutral[$n] -and !$seen[$n]) { $seen[$n]=$true; $queue.Enqueue($n) }
                        }
                    }
                    $cx=$sumX/[double]$component.Count; $cy=$sumY/[double]$component.Count
                    # Limit cleanup to peripheral hair areas. Preserve central facial details.
                    if ($component.Count -ge 4 -and $component.Count -le 250 -and ($cx -lt $w*0.23 -or $cx -gt $w*0.77 -or $cy -lt $h*0.18)) {
                        foreach ($i in $component) {
                            $dst.SetPixel(($i % $w),([int][Math]::Floor($i/[double]$w)),[Drawing.Color]::Transparent)
                            $removed++
                        }
                    }
                }
                $name=$file.Name -replace '_official_v01\.png$','_edge_review_v02.png'
                $out=Join-Path $outDir $name
                $dst.Save($out,[Drawing.Imaging.ImageFormat]::Png)
                $records += [pscustomobject]@{
                    character_folder=$file.Directory.Name
                    source=$file.FullName.Substring($ProjectRoot.Length+1).Replace('\','/')
                    output=$out.Substring($ProjectRoot.Length+1).Replace('\','/')
                    width=$w; height=$h; removed_pixels=$removed
                    source_sha256=(Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
                    output_sha256=(Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash.ToLowerInvariant()
                    status='REVIEW'
                }
                $x=$col*190; $y=$row*205
                $g.DrawString(($groups[$row].Name+' / '+('{0:D2}' -f ($col+1))),$font,[Drawing.Brushes]::White,[single]($x+4),[single]($y+2))
                $g.DrawImageUnscaled($dst,($x+[int]((190-$w)/2)),($y+25))
            } finally { $dst.Dispose(); $src.Dispose() }
        }
    }
    $sheet.Save((Join-Path $sheetDir 'expression_edge_review_v02.png'),[Drawing.Imaging.ImageFormat]::Png)
} finally { $font.Dispose(); $g.Dispose(); $sheet.Dispose() }
$records | ConvertTo-Json -Depth 5 | Set-Content (Join-Path $outDir 'manifest.json') -Encoding utf8
Write-Output "Created $($records.Count) expression review crops."
