# Official Minh Asset Extraction — QC and Handoff

**Batch date:** 2026-12-08  
**Overall quality status:** REVIEW  
**Source:** `D:/download/Bảng sprite pixel art nhân vật Minh.png`  
**Archived copy:** `StartAgain_Assets/00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png`

## Source record

- 1536×1024 PNG, opaque RGB (`Format24bppRgb`), 2,682,720 bytes.
- SHA-256: `AC1C8F604A04810CE9B754839775E3AF3F5B093F77DCB8CA2161DBF0F93EF978`.
- The archived project copy has the same SHA-256 as the user-supplied original. The source was not modified.
- The checkerboard is baked into the RGB image; it is not an alpha channel. Alpha masks below are segmentation results and require manual edge review.

## Extracted outputs

All crops are at native source resolution. No artwork was generated, redrawn, recolored, or resampled.

| Set | Count | Output dimensions | Result |
| :--- | ---: | :--- | :--- |
| Dialogue portrait | 1 | 390×442 | Transparent cutout; lower torso remains cropped as in the source |
| Existing expression busts | 8 | 160×160 each | Transparent cutouts of the eight source expressions |
| Turnaround views | 4 | Front 150×253; other views 150×265 | Transparent front/right/back/left standing cutouts |
| Additional poses | 6 | 96×150 or 96×140 | Transparent cutouts of the six supplied poses |
| Source reference panels | 6 | 728×337; 752×636; 301×349; 441×176; 301×161; 301×110 | Opaque native-size panels for animation examples, turnaround, poses, palette, props, and VFX |

The 19 character cutouts use binary alpha. The six panels remain opaque because they contain labels, panel borders, and the baked checkerboard; they are reference material, not standalone in-game art.

## Quality checks

- 25/25 manifest entries resolve to files.
- 25/25 output dimensions match their manifest entries.
- Every visible pixel in each extracted crop matches the RGB value at the recorded source coordinate; the comparison found zero visible-pixel mismatches.
- 19/19 character cutouts have binary alpha only (0 or 255); no semitransparent halo pixels were found.
- The original and archived source hashes match.
- All nine required category/contact sheets listed in the manifest exist. The portrait, turnaround, and additional-pose sheets were visually inspected on dark and neutral backgrounds; the six opaque source-panel sheets were visually inspected against their crops.
- Automated structure and source-pixel checks pass. **The exported assets remain REVIEW**, because a checkerboard is flattened into the source and flood-fill segmentation is not a ground-truth mask. Manually check cutout edges, especially pale shirt areas, hair gaps, straps, sleeves, hands, and shoes, before treating them as production-ready.

Per-asset results are in `official_minh_extraction_qc.csv`; source regions and processing details are in `01_Character_Portraits/Minh/asset_manifest.json`.

## Source-supported items not exported as runtime assets

- The nine animation rows remain as one opaque source reference panel. The sheet does not specify exact frame boxes, pivots, timing, or runtime frame dimensions; no animation frames or timing were inferred.
- The eight props and six VFX icons remain in their opaque source-panel crop. They are too small and embedded in the flattened preview to claim as clean standalone transparent production assets without additional source material or manual mask review.
- The palette swatches are preserved in a source panel. No palette hex values were sampled or inferred for this handoff.
- No clean classroom/environment background or standalone dialogue UI component appears in the official Minh sheet. The dialogue UI example supplied earlier is a separate visual reference, not a Minh source asset.
- No clean official portrait source for Thu has been supplied in this batch; the small existing project sprite is insufficient for a dialogue portrait.

## Runtime status

These outputs are source-derived review assets. They were not added to game scenes or runtime sprite animations. The Godot executable was not available on `PATH`, so no engine import check was performed. Runtime frame size, anchor, filtering, and dialogue layout still need project-level validation before production integration.

## Related files

- Project-wide image inventory: `source_image_inventory.csv` (402 supported images scanned after the Lâm handoff; `.git` administrative objects excluded).
- Inventory summary and duplicate candidates: `source_image_inventory_summary.md` (37 exact-duplicate groups). The remaining groups are listed with full paths; use the character folders and manifests as the source of truth.
- Pre-extraction source analysis: `official_minh_image_analysis_before_extraction.md`.
- Source archive mapping: `../00_Source_References/source_reference_manifest.json`.

