# Cô Hạnh (NPC-003) — Asset Extraction and QC Handoff

**Role shown on the official board:** Market Coordinator  
**Source:** `D:/Saved Games/download/Bảng nhân vật pixel art Cô Hạnh.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Hanh/hanh_official_market_coordinator_board_2026-12-08.png`  
**Source SHA-256:** `E9AF59504C1E4F3E5D18541375CA147728DDCC018B31E5289B645EA025189CBA`

## Delivered files

- `01_Character_Portraits/Hanh/`: one bust portrait and the eight existing expression portraits, plus `asset_manifest.json`. The bust crop is 360×376 px; each expression crop is 150×160 px.
- `03_Character_Sprites/Hanh/`: four standing turnaround views and three additional static poses. The turnaround frames keep a shared 277 px height; source widths vary by view. The pose crops are 98–105×220 px.
- `05_Scene_Elements/Hanh/`: seven supplied props and five VFX drawings.
- `02_Character_Expressions/reference_panels/`, `03_Character_Sprites/reference_panels/`, `05_Scene_Elements/reference_panels/`, and `07_Processed_Assets/reference_panels/`: seven opaque source-panel crops for expressions, turnaround, palette, animation rows, poses, props, and VFX.
- `08_Contact_Sheets/`: twelve flat, character-prefixed sheets: five extracted-asset previews and seven source-panel previews.
- `09_Reports/official_hanh_extraction_qc.csv`: per-file automated verification results.

The three `Hanh` character folders have no child folders. The character PNGs are stored directly inside their existing category folders.

## Verification

- 35 manifest outputs checked: **35/35 present**, dimensions matched, and no non-binary alpha values found.
- Every visible RGB pixel in an extracted cutout matches the corresponding source region. Alpha is added by a deterministic, perimeter-connected checkerboard mask; no resampling, recoloring, redraw, inpainting, or detail synthesis was used.
- The archived source hash matches the user-designated source hash.
- All **12/12** listed contact sheets exist. The dialogue portraits, turnaround views, poses, props, VFX, and seven panel previews were visually inspected.
- Source-labeled palette values are retained in the manifest and the palette sampling JSON. The original printed labels remain authoritative; antialiasing and shading in the flattened board can make a raster sample differ from its printed hex value.

## Asset status and known limitations

**Overall: REVIEW.** The source PNG is opaque RGB with a checkerboard baked into the pixels, so it does not provide a true alpha matte. The extracted alpha edges can contain checkerboard remnants or remove pale details. Inspect portraits, hair edges, the light tote, skin/shirt boundaries, produce, and small VFX against both light and dark backgrounds before production use.

- The large bust portrait is clipped at the lower torso by the source panel. No missing clothing or anatomy was fabricated.
- The Front turnaround crop intersects the title bar by two rows. Those two rows are made transparent; hidden source detail was not reconstructed. The top silhouette is therefore marked for review.
- Expression crops contain only the eight expressions visible on the board. Detached exclamation marks and the speech bubble remain in the opaque reference panel rather than being attributed to the character portrait.
- The labeled animation rows remain reference panels. The source does not define reliable frame rectangles, frame timing, pivots, or runtime sheet dimensions, so no animation sheet was invented.
- The image contains no clean location background or reusable dialogue UI components.
- Extracted cutouts are source-scale crops; no upscaling was performed. Small props and effects may need larger source art for close-up use.

## Godot use

The transparent cutouts are PNGs, but their `REVIEW` status should be resolved before importing them as final runtime sprites. The opaque reference panels are documentation only. This handoff does not modify scenes, scripts, import settings, or game architecture.

