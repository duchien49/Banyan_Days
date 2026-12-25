# Official Bình Asset Extraction — QC and Handoff

**Batch date:** 2026-12-08  
**Character:** Bình · `NPC-002` · Delivery Driver  
**Overall quality status:** REVIEW

## Source record

- User-supplied source: `D:/Saved Games/download/Bảng nhân vật pixel Bình — Tài xế giao hàng.png`.
- Archived source: `StartAgain_Assets/00_Source_References/Binh/binh_official_delivery_board_2026-12-08.png`.
- PNG, **1536×1024 px**, opaque RGB (`Format24bppRgb`), 2,791,806 bytes.
- SHA-256: `83D2ABD85B1C31548C41B363B587A607E56B74BF4B3B0F55E828E7C6810455C8`. The archived file is byte-identical to the user source; the original was not modified.
- The checkerboard is flattened into RGB, so the source has no true alpha channel.

## Exported assets

All outputs preserve native source pixels and aspect ratios. No artwork was generated, redrawn, recolored, inpainted, or upscaled.

| Set | Count | Output details |
| :--- | ---: | :--- |
| Dialogue portraits | 9 | One 354×376 bust plus eight existing 150×150 expression crops |
| Turnaround views | 4 | Front, right, back, and left; approximately 120–130×284 |
| Additional poses | 3 | Carrying parcel, checking receipt, delivery-bag back view; 103–111×220 |
| Props | 6 | Parcel, receipt, smartphone, backpack, helmet, scooter; source-sized cuts |
| VFX icons | 5 | Dialogue bubble, question mark, exclamation mark, sparkles, location pin |
| Opaque reference panels | 7 | Turnaround, expressions, palette, animation rows, poses, props, and VFX |
| **Total manifest entries** | **34** | 27 segmented cutouts plus 7 opaque source-panel crops |

Portrait PNGs are directly in `01_Character_Portraits/Binh/`, character cutouts in `03_Character_Sprites/Binh/`, and props/VFX directly in `05_Scene_Elements/Binh/`. These character folders have no nested subfolders. Source panels are in category-level `reference_panels/` folders. Twelve contact sheets are in `08_Contact_Sheets/`.

## Quality checks

- 34/34 manifest outputs exist, match documented dimensions, and preserve the source RGB values for every visible output pixel.
- 34/34 outputs have binary alpha or remain opaque as specified; no partial-alpha pixels were introduced.
- The original source hash matches the archived source copy.
- 12/12 contact sheets exist and were visually inspected. The first-pass prop edge fragments and VFX header fragments were excluded by tightening their source rectangles.
- Automated structure, dimensions, and source-pixel checks pass. Assets remain **REVIEW** because the checkerboard is flattened into the source and the character/icon masks are approximate.
- Per-asset results are in `official_binh_extraction_qc.csv`; source coordinates and processing details are in `01_Character_Portraits/Binh/asset_manifest.json`.

## Source material retained as reference

- The animation rows remain an opaque reference panel. Cell bounds, pivots, timing, and runtime dimensions are not specified, so no animation frames were inferred.
- The tear and breath-puff marks beside two expressions remain visible in the opaque expressions panel. They were not exported separately because their tiny shapes do not separate cleanly from the flattened background.
- The portrait source clips Bình's lower torso at the panel boundary; no missing body area was fabricated.
- No clean environment background or standalone UI component is present in the board.
- The 12 printed palette labels are transcribed in the pre-extraction analysis and separately recorded with sampled raster-center values in `binh_official_palette_samples.json`.
- Project inventory, regenerated after the Lâm handoff, scans 402 supported images and lists 37 exact-duplicate groups in `source_image_inventory_summary.md`; these include source-region/working copies. The canonical character folders and their manifests are the handoff locations.
- No game scene or runtime animation was changed.


