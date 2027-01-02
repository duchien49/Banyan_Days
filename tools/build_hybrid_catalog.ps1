param([string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot))

$ErrorActionPreference = 'Stop'
$pipeline = Join-Path $ProjectRoot 'StartAgain_ArtPipeline'
$manifestDir = Join-Path $pipeline '08_ASSET_MANIFESTS'
[void][IO.Directory]::CreateDirectory($manifestDir)
$previous=@{}
$catalogPath=Join-Path $manifestDir 'character_catalog.json'
if (Test-Path -LiteralPath $catalogPath) {
    $old=Get-Content -Raw $catalogPath | ConvertFrom-Json
    foreach ($character in $old.characters) { $previous[$character.character_id]=$character }
}
$characters = @()
$ids = [Collections.Generic.HashSet[string]]::new()
foreach ($file in Get-ChildItem (Join-Path $ProjectRoot 'StartAgain_Assets/01_Character_Portraits') -Recurse -Filter 'asset_manifest.json' | Sort-Object FullName) {
    $m = Get-Content -Raw -LiteralPath $file.FullName | ConvertFrom-Json
    $id = if ($m.character_id) { [string]$m.character_id } else { 'player_minh' }
    if (-not $ids.Add($id)) { throw "Duplicate character ID: $id" }
    $entries = @()
    foreach ($asset in $m.assets) {
        $path = [string]$asset.output_file
        if (-not (Test-Path -LiteralPath (Join-Path $ProjectRoot $path))) { throw "Missing asset: $path" }
        $entries += [pscustomobject]@{
            asset_id = $asset.asset_id
            type = $asset.asset_type
            path = $path
            source = $asset.source_file
            status = if ($asset.quality_status) { $asset.quality_status } else { 'REVIEW' }
        }
    }
    $identity=[pscustomobject]@{
        required = $true
        reference = $m.source_file
        fields = @('face','hair','eyes','proportions','outfit','palette')
        approval = 'REVIEW'
    }
    $outfits=@()
    $history=@('Source extraction v01')
    if ($previous.ContainsKey($id) -and $previous[$id].source_sha256 -eq $m.source_sha256 -and
        $previous[$id].source -eq $m.source_file) {
        $identity=$previous[$id].identity_lock
        $outfits=@($previous[$id].approved_outfits)
        $history=@($previous[$id].version_history)
    }
    $characters += [pscustomobject]@{
        character_id = $id
        display_name = if ($m.display_name) { $m.display_name } else { $file.Directory.Name }
        identity_lock = $identity
        source = $m.source_file
        source_sha256 = $m.source_sha256
        source_manifest = $file.FullName.Substring($ProjectRoot.Length+1).Replace('\','/')
        contact_sheets = @($m.contact_sheets | Where-Object { $_ })
        approved_outfits = $outfits
        version_history = $history
        assets = $entries
    }
}
$catalog = [pscustomobject]@{ version = '1.0'; approval_policy = 'Explicit approval required before export'; characters = $characters }
$catalog | ConvertTo-Json -Depth 12 | Set-Content (Join-Path $manifestDir 'character_catalog.json') -Encoding utf8
$spriteManifest = Join-Path $pipeline '05_PROCESSING_WORKSPACE/pixel_sprite_review_v02/manifest.json'
$spriteEntries = @()
if (Test-Path -LiteralPath $spriteManifest) {
    $spriteEntries = @(Get-Content -Raw $spriteManifest | ConvertFrom-Json)
}
$world = [pscustomobject]@{
    version = '1.0'
    profile = 'pixel_world'
    gameplay_sprites = $spriteEntries
    environments = @()
    buildings = @()
    furniture = @()
    props = @()
    backgrounds = @()
    midgrounds = @()
    foregrounds = @()
    lighting = @()
    notes = 'Empty categories have no new validated pixel assets in this batch. Existing scene art and procedural world remain unchanged.'
}
$world | ConvertTo-Json -Depth 10 | Set-Content (Join-Path $manifestDir 'pixel_world_catalog.json') -Encoding utf8
Write-Output "Indexed $($characters.Count) characters."
