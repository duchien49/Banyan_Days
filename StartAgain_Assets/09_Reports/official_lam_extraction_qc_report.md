# Lâm (NPC-005) — Asset Extraction and QC Handoff

**Role shown on the source board:** Operations Partner  
**Source:** `D:/Saved Games/download/Bảng nhân vật pixel art Lâm – NPC-005.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Lam/lam_official_npc005_operations_partner_board_2026-12-09.png`  
**Source SHA-256:** `287ADB78ABB5FA906300CE59F18DCAF6B1BEFAD5FD04F8CAA1EB8965F3FA7599`

## Delivered assets

- `01_Character_Portraits/Lam/`: one official bust portrait and eight source-present expression portraits, plus `asset_manifest.json`.
- `03_Character_Sprites/Lam/`: four static turnaround cutouts and three additional poses. The four turnaround crops share a 304 px height; source widths vary from 124 to 132 px. Pose crops are 102–112×220–222 px.
- `05_Scene_Elements/Lam/`: five supplied props/items and five VFX drawings.
- Seven opaque panel crops are stored in category-level `reference_panels/` directories for turnaround, expressions, palette, animation rows, poses, props, and VFX.
- Twelve flat contact sheets in `08_Contact_Sheets/` show the extracted groups and source panels.
- `09_Reports/official_lam_extraction_qc.csv` contains automated per-file verification results.

The three character folders contain files directly and no child folders: portraits (8 expressions plus bust and manifest), sprites/poses (7 PNGs), and scene elements (10 PNGs).

## Verification

- **33/33** manifest outputs exist and match their recorded dimensions.
- Kept RGB pixels match the corresponding source regions exactly; alpha values are binary with no partially transparent pixels. The archived source hash matches the user-designated source.
- **12/12** contact sheets exist and were visually inspected, including the seven opaque source-panel previews.
- The printed palette values are recorded in the manifest and sampling JSON. The printed labels are authoritative; center-pixel samples may differ due to antialiasing/shading in the flattened board.
- The project-wide image inventory currently records 402 supported images and 37 exact-duplicate groups; duplicate groups include intentional source-region/working copies.

## Quality status and source limitations

**Overall status: REVIEW.** The source PNG is opaque RGB with a checkerboard baked into the pixels. The extracted transparency uses an approximate color-key mask, so checkerboard remnants or removal of pale details are possible. Check the hair edges, light shirt/ID card, pale document, and small props/VFX on both light and dark backgrounds before production use.

- The source supplies a bust portrait cropped at the chest/shoulders; it does not contain a full-body portrait.
- The Front turnaround crop intersects the `Turnaround` badge. The first ten source rows of that crop are transparent; no hidden hair or other pixels were reconstructed. Review its top silhouette against the original sheet.
- Only the eight expressions visible on the source board were exported. Detached sweat and punctuation marks remain in the opaque expressions panel rather than being attached to face portraits.
- The animation/action rows are retained as reference panels. The source does not provide dependable frame rectangles, pivots, timing, or runtime sheet dimensions, so no production animation sheet was inferred.
- The board contains no clean scene background or reusable dialogue UI component.
- Crops remain at source resolution. Small icons, text-like details in the document, and the pen may not read at large in-game display sizes.

## Godot handoff

Transparent cutouts are PNGs, but keep their `REVIEW` status until matte edges are checked against a true transparent source. The opaque panels are references, not runtime spritesheets. This handoff does not edit scenes, scripts, project settings, or import settings, and the assets have not been tested in-engine.

