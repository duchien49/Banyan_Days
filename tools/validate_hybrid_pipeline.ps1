param(
    [string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot),
    [switch]$ForExport
)

$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
$pipeline=Join-Path $ProjectRoot 'StartAgain_ArtPipeline'
$config=Get-Content -Raw (Join-Path $pipeline 'PIPELINE_CONFIG.json') | ConvertFrom-Json
$catalog=Get-Content -Raw (Join-Path $ProjectRoot $config.identity.catalog) | ConvertFrom-Json
$ids=@{}
$folders=@{}
foreach ($character in $catalog.characters) {
    if ($ids.ContainsKey($character.character_id)) { throw "Duplicate character ID: $($character.character_id)" }
    $ids[$character.character_id]=$character
    $folder=Split-Path -Leaf (Split-Path -Parent $character.source_manifest)
    $folders[$folder]=$character.character_id
    $hash=(Get-FileHash -LiteralPath (Join-Path $ProjectRoot $character.source) -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($hash -ne $character.source_sha256.ToLowerInvariant()) { throw "Source hash mismatch: $($character.character_id)" }
}
$sets=@('portrait_edge_review_v02','expression_edge_review_v02','pixel_sprite_review_v02')
$count=0
foreach ($set in $sets) {
    $path=Join-Path $pipeline "05_PROCESSING_WORKSPACE/$set/manifest.json"
    $entries=Get-Content -Raw $path | ConvertFrom-Json
    foreach ($entry in $entries) {
        $id=$entry.character_id
        if (!$id -and $entry.character_folder) { $id=$folders[$entry.character_folder] }
        if (!$id -or !$ids.ContainsKey($id)) { throw "Unknown character in $set" }
        if ($entry.status -notin $config.validation_statuses) { throw "Invalid status: $($entry.output)" }
        $src=Join-Path $ProjectRoot $entry.source
        $out=Join-Path $ProjectRoot $entry.output
        if ((Get-FileHash -LiteralPath $src -Algorithm SHA256).Hash.ToLowerInvariant() -ne $entry.source_sha256) { throw "Source changed: $src" }
        if ((Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash.ToLowerInvariant() -ne $entry.output_sha256) { throw "Output changed: $out" }
        $image=[Drawing.Bitmap]::new($out)
        try {
            if ($image.Width -ne $entry.width -or $image.Height -ne $entry.height) { throw "Dimensions changed: $out" }
        } finally { $image.Dispose() }
        if ($set -eq 'pixel_sprite_review_v02' -and
            ($entry.width -ne $entry.frame_width*$entry.columns -or $entry.height -ne $entry.frame_height*$entry.rows)) {
            throw "Invalid sprite grid: $out"
        }
        if ($ForExport) {
            $identity=$ids[$id].identity_lock
            if ($entry.status -ne 'PASS' -or !$entry.approved_by -or
                $identity.approval -ne 'PASS' -or !$identity.approved_by) {
                throw "Export requires asset and identity approval: $out"
            }
        }
        $count++
    }
}
Write-Output "Validated $count review assets and $($ids.Count) character identities."
