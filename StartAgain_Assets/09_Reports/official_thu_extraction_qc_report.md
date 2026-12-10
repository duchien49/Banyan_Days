# Official Thu Asset Extraction — QC and Handoff

**Batch date:** 2026-12-08  
**Overall quality status:** REVIEW  
**Character:** Thu · `NPC-001` · `npc_thu` · Local Agricultural Supplier

## Source record

- User-supplied source: `D:/Saved Games/download/Bảng nhân vật pixel art Thu.png`.
- Archived copy: `StartAgain_Assets/00_Source_References/Thu/thu_official_character_board_2026-12-08.png`.
- PNG, **1535×1024 px**, `Format24bppRgb`, 2,517,544 bytes.
- SHA-256: `A8E9A6700506969C64F4CD29787737C0D65CFD212C70E892C3FA5CB618AEB30F`. The archived copy is byte-identical; the original was not modified.
- The checkerboard is baked into opaque RGB pixels. It is not an alpha channel, so cutout alpha comes from approximate background segmentation and stays REVIEW.

## Exported asset sets

All image crops preserve native source pixels. Nothing was generated, redrawn, recolored, inpainted, or resized.

| Set | Count | Output details |
| :--- | ---: | :--- |
| Dialogue portrait and expressions | 7 | One detailed bust at 318×372 and six existing expression crops at 176×172 or 176×156 |
| Turnaround | 4 | Front, right, back, and left; each 120×272 |
| Additional poses | 3 | Carrying produce, checking paper, folded arms; 96–106×220 |
| Props | 7 | Produce crate, receipt, ledger, tote bag, leafy greens, tomatoes, cucumbers; source-sized cuts |
| VFX icons | 4 | Dialogue bubble, check mark, question mark, sparkles |
| Opaque source panels | 7 | Turnaround, expressions, palette, animation rows, poses, props, and VFX; kept for comparison and traceability |
| **Total manifest entries** | **32** | 25 segmented cutouts plus 7 opaque source-panel crops |

The 12 contact sheets are listed in `01_Character_Portraits/Thu/asset_manifest.json`. Each includes the source filename, source dimensions and region, output dimensions, and REVIEW status.

## Quality checks

- 32/32 manifest outputs exist at their documented paths and dimensions.
- For every output, all visible pixels match the corresponding source RGB coordinates; the check found zero visible-pixel mismatches.
- Character, prop, and VFX cutouts have binary alpha only (0 or 255); no semitransparent alpha pixels were found.
- Original and archived source hashes match.
- 12/12 contact sheets exist. Portraits, turnaround, poses, props, VFX, palette, and the reference panels were visually inspected. The cucumber crop retains a tiny isolated-looking raster mark near one end; it remains REVIEW because the flattened reference does not make its intent certain.
- Automated file, dimension, alpha, and source-pixel checks pass. The extraction remains **REVIEW**, not PASS, because the source has a baked checkerboard and the masks are not a ground-truth alpha channel.

Per-asset results are in `official_thu_extraction_qc.csv`; processing parameters and source coordinates are in `01_Character_Portraits/Thu/asset_manifest.json`.

## Palette notes

The 12 printed hex labels are preserved in `07_Processed_Assets/thu_official_source_working/thu_official_palette_samples.json`, together with sampled raster-center values and coordinates. The sampled center color differs from the printed label for all 12 swatches, consistent with visible shading/softening in the board. Treat the printed labels as the source's stated palette and the raster samples as observations of this flattened sheet; they are recorded separately.

## Source material not promoted to runtime assets

- Eight animation rows are kept as an opaque reference panel. The image does not specify frame rectangles, pivots, timing, or runtime frame sizes, so no animation sheet or timing was inferred.
- No clean environment background or standalone dialogue UI component appears on Thu's board.
- Props and effects are tiny source icons. Their cutouts are review extracts and still need manual edge confirmation before production use.
- The full bust and six expressions are available only at the source's displayed resolution; they were not enlarged to fabricate detail.
- The Godot executable was unavailable on `PATH`; no engine import or runtime integration check was performed.

## Inventory and duplicate copies

The accidental nested export tree was removed after checking each duplicate against a canonical copy by SHA-256. Its 31 exact duplicate PNGs were removed; the distinct earlier neutral mask was preserved at `legacy/character_thu_expression_01_neutral_legacy_mask.png`. The superseded manifest is also preserved in `legacy/`. The updated project-wide image counts and remaining duplicate candidates are recorded in `source_image_inventory_summary.md`.

