# Start Again — Minh Portrait Extraction QC

**Date:** 2026-12-08  
**Source analysis:** [`asset_analysis_before_extraction.md`](asset_analysis_before_extraction.md)  
**Source inventory:** [`source_image_inventory.csv`](source_image_inventory.csv)  
<<<<<<< HEAD
**Asset manifest:** [`../01_Character_Portraits/Minh/asset_manifest.json`](../01_Character_Portraits/Minh/asset_manifest.json)  
**Contact sheet:** [`../08_Contact_Sheets/Minh/character_minh_source_portraits_contact_sheet.png`](../08_Contact_Sheets/Minh/character_minh_source_portraits_contact_sheet.png)
=======
**Asset manifest:** [`../01_Character_Portraits/asset_manifest.json`](../01_Character_Portraits/asset_manifest.json)  
**Contact sheet:** [`../08_Contact_Sheets/character_minh_source_portraits_contact_sheet.png`](../08_Contact_Sheets/character_minh_source_portraits_contact_sheet.png)
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Exported source crops

- Eight expression crops from `assets/characters/player/concept/minh_master_design.png`.
- One larger half-body crop from the same source board.
- Expression crops are 96–112×160 px; widths vary slightly to retain source composition without scaling. The half-body crop is 354×480 px. All dimensions are direct source-region crops with no resizing.
- Every file is **REVIEW**, not PASS. The expression crops retain the opaque board background. Source annotations remain in crops where they touch or overlap the character; this preserves the original pixels.
- The half-body crop retains its village background and the original composition's lower crop.
- The contact sheet shows each filename, source filename and resolution, source region, output dimensions, and review status. It uses nearest-neighbor enlargement for preview only.

## Mask test result

A non-generative perimeter flood-fill test was archived in `StartAgain_Assets/07_Processed_Assets/minh_master_design_working/mask_attempts_nonproduction/`. It was rejected: the flattened source uses similarly pale pixels for the paper background and parts of Minh's shirt, which created pale halos and removed clothing pixels. Those test cutouts are **FAILED** and are not production assets. No source image was changed.

## Source integrity and readiness

- The SHA-256 of `minh_master_design.png` still matches the initial inventory.
- The exported expression crops preserve the source's visible facial variations; no expressions, poses, face details, or hidden anatomy were drawn or reconstructed.
- No clean transparent dialogue portrait can be made from this flattened board without losing source details. Minh's existing 48×48 portrait and 32×32 expression tiles remain avatar-scale references; they are not upscaled.
- Thu's current source is only a 16×24-per-frame sprite. A detailed Thu dialogue portrait is **UNAVAILABLE** until a higher-resolution source image is provided.
- The earlier 112×160 portrait drafts under `assets/characters/**/drafts/` are not source extractions. They were left untouched and are not approved by this extraction batch.

## Required source to continue

For production-ready transparent dialogue portraits, provide original art for Minh and Thu with the intended bust crop visible and no scene/UI background over the character. A layered source file or clean transparent PNG is ideal. Without that material, the current outputs remain reference crops for review only.
