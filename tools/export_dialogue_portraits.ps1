param([string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot), [switch]$ReplaceGenerated)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$sourceDir = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/05_PROCESSING_WORKSPACE/portrait_edge_review_v02'
$targetDir = Join-Path $ProjectRoot 'runtime_assets/dialogue/portraits'
[void][IO.Directory]::CreateDirectory($targetDir)
$manifest = Get-Content -Raw -Encoding utf8 (Join-Path $sourceDir 'manifest.json') | ConvertFrom-Json
$records = @()
foreach ($entry in $manifest) {
    $source = Join-Path $ProjectRoot $entry.output
    $name = ([IO.Path]::GetFileName($source) -replace '_bustup_edge_review_v02.png$', '.png' -replace '^character_', '')
    $target = Join-Path $targetDir $name
    if ((Test-Path -LiteralPath $target) -and -not $ReplaceGenerated) { throw "Output already exists: $target" }
    $bitmap = [Drawing.Bitmap]::new($source)
    try {
        $w = $bitmap.Width; $h = $bitmap.Height
        $seen = [bool[]]::new($w * $h)
        $opaque = [bool[]]::new($w * $h)
        for ($y = 0; $y -lt $h; $y++) {
            for ($x = 0; $x -lt $w; $x++) { $opaque[$y*$w+$x] = $bitmap.GetPixel($x,$y).A -gt 0 }
        }
        $queue = [Collections.Generic.Queue[int]]::new()
        $removed = 0
        for ($start = 0; $start -lt $w*$h; $start++) {
            if ($seen[$start] -or -not $opaque[$start]) { continue }
            $component = [Collections.Generic.List[int]]::new()
            $minX = $w; $minY = $h; $maxX = 0; $maxY = 0
            $queue.Enqueue($start); $seen[$start] = $true
            while ($queue.Count -gt 0) {
                $i = $queue.Dequeue(); $component.Add($i)
                $x = $i % $w; $y = [int][Math]::Floor($i / [double]$w)
                $minX = [Math]::Min($minX,$x); $maxX = [Math]::Max($maxX,$x)
                $minY = [Math]::Min($minY,$y); $maxY = [Math]::Max($maxY,$y)
                foreach ($n in @($(if($x -gt 0){$i-1}),$(if($x -lt $w-1){$i+1}),$(if($y -gt 0){$i-$w}),$(if($y -lt $h-1){$i+$w}))) {
                    if ($null -ne $n -and $opaque[$n] -and -not $seen[$n]) { $seen[$n] = $true; $queue.Enqueue($n) }
                }
            }
            # Source boards sometimes leave a detached title tab in the upper left.
            if ($minX -le 3 -and $minY -le 3 -and $maxY -lt 48 -and $component.Count -lt 7000) {
                foreach ($i in $component) {
                    $bitmap.SetPixel(($i % $w),[int][Math]::Floor($i / [double]$w),[Drawing.Color]::Transparent)
                }
                $removed += $component.Count
            }
        }
        # Remove the printed title tab from the derived copy only.
        $tabs = @{ npc_binh=@(108,26); npc_customer_regular=@(109,35); npc_hanh=@(105,27); npc_lam=@(106,37); player_minh=@(135,39); npc_thu=@(71,33); npc_walk_in_customer=@(110,32) }
        $tab = $tabs[[string]$entry.character_id]
        for ($y=0; $y -lt $tab[1]; $y++) {
            for ($x=0; $x -lt $tab[0]; $x++) { $bitmap.SetPixel($x,$y,[Drawing.Color]::Transparent) }
        }
        $removed += $tab[0]*$tab[1]
        if ($ReplaceGenerated) {
            $stream = [IO.File]::Open($target,[IO.FileMode]::Create,[IO.FileAccess]::Write)
            try { $bitmap.Save($stream,[Drawing.Imaging.ImageFormat]::Png) } finally { $stream.Dispose() }
        } else { $bitmap.Save($target,[Drawing.Imaging.ImageFormat]::Png) }
        $records += [pscustomobject]@{ character_id=$entry.character_id; source=$entry.output; output="runtime_assets/dialogue/portraits/$name"; width=$w; height=$h; removed_title_pixels=$removed; source_sha256=(Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash.ToLowerInvariant(); status='INTEGRATION_REVIEW' }
    } finally { $bitmap.Dispose() }
}
$records | ConvertTo-Json -Depth 5 | Set-Content -Encoding utf8 (Join-Path $targetDir 'manifest.json')
Write-Output "Prepared $($records.Count) dialogue portraits."
