param(
    [Parameter(Mandatory=$true)][string]$Godot,
    [string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$stage = Join-Path ([IO.Path]::GetTempPath()) ('banyan_hybrid_' + [IO.Path]::GetRandomFileName())
$qa = Join-Path $stage 'qa_assets'
$portraits = Join-Path $qa 'portraits'
[void][IO.Directory]::CreateDirectory($portraits)
$sprites = Join-Path $qa 'sprites'
[void][IO.Directory]::CreateDirectory($sprites)
$expressions = Join-Path $qa 'expressions'
[void][IO.Directory]::CreateDirectory($expressions)
[void][IO.Directory]::CreateDirectory((Join-Path $stage 'scenes/ui'))
[void][IO.Directory]::CreateDirectory((Join-Path $stage 'scripts/dialogue'))
Copy-Item (Join-Path $ProjectRoot 'project.godot') (Join-Path $stage 'project.godot')
$settingsPath = Join-Path $stage 'project.godot'
$settings = Get-Content -Raw $settingsPath
$settings.Replace('res://scenes/main/Main.tscn', 'res://scenes/ui/HybridDialogue.tscn') | Set-Content $settingsPath -Encoding utf8
Copy-Item (Join-Path $ProjectRoot 'scenes/ui/HybridDialogue.tscn') (Join-Path $stage 'scenes/ui/')
Copy-Item (Join-Path $ProjectRoot 'scripts/dialogue/hybrid_dialogue.gd') (Join-Path $stage 'scripts/dialogue/')
Copy-Item (Join-Path $ProjectRoot 'tests/test_hybrid_import.gd') (Join-Path $stage 'test_hybrid_import.gd')
$review = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/05_PROCESSING_WORKSPACE/portrait_edge_review_v02'
$manifest = Get-Content -Raw (Join-Path $review 'manifest.json') | ConvertFrom-Json
foreach ($entry in $manifest) {
    Copy-Item (Join-Path $ProjectRoot $entry.output) $portraits
}
Copy-Item (Join-Path $review 'manifest.json') $qa
$spriteReview = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/05_PROCESSING_WORKSPACE/pixel_sprite_review_v02'
$spriteManifest = Get-Content -Raw (Join-Path $spriteReview 'manifest.json') | ConvertFrom-Json
foreach ($entry in $spriteManifest) {
    Copy-Item (Join-Path $ProjectRoot $entry.output) $sprites
}
Copy-Item (Join-Path $spriteReview 'manifest.json') (Join-Path $qa 'sprite_manifest.json')
$expressionReview = Join-Path $ProjectRoot 'StartAgain_ArtPipeline/05_PROCESSING_WORKSPACE/expression_edge_review_v02'
$expressionManifest = Get-Content -Raw (Join-Path $expressionReview 'manifest.json') | ConvertFrom-Json
foreach ($entry in $expressionManifest) {
    Copy-Item (Join-Path $ProjectRoot $entry.output) $expressions
}
Copy-Item (Join-Path $expressionReview 'manifest.json') (Join-Path $qa 'expression_manifest.json')
Copy-Item (Join-Path $ProjectRoot 'assets/characters/spritesheets/sa_chr_minh_idle_mvp.png') (Join-Path $qa 'minh_idle.png')
$oldAppData = $env:APPDATA; $oldLocalAppData = $env:LOCALAPPDATA
try {
    $env:APPDATA=$stage; $env:LOCALAPPDATA=$stage
    & $Godot --headless --path $stage --editor --import --log-file (Join-Path $stage 'import.log')
    if ($LASTEXITCODE -ne 0) { throw "Godot import failed with exit code $LASTEXITCODE" }
    & $Godot --headless --path $stage --log-file (Join-Path $stage 'test.log') --script res://test_hybrid_import.gd
    if ($LASTEXITCODE -ne 0) { throw "Godot validation failed with exit code $LASTEXITCODE" }
} finally {
    $env:APPDATA=$oldAppData; $env:LOCALAPPDATA=$oldLocalAppData
}
Write-Output "Isolated Godot import project: $stage"
