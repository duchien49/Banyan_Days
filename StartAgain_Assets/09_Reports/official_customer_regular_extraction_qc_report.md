# Khách quen — Official Source Extraction and QC Handoff

**Source-board label:** `KHÁCH QUEN — npc_customer_regular | MVP Gameplay Archetype`  
**Personal name / NPC number:** Not supplied on the source board; none assigned.  
**Source:** `D:/Saved Games/download/Bảng thiết kế NPC khách quen pixel art.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Customer_Regular/customer_regular_official_mvp_gameplay_archetype_board_2026-12-09.png`  
**Source dimensions:** 1536×1024 px, opaque PNG (`Format24bppRgb`); checkerboard is part of the pixels.  
**Source SHA-256:** `E2FE7F2F8473A9EA62C6F0CA0880F06A3003BB8BF70956E638892D8D2903205B`

## Delivered assets

- `01_Character_Portraits/Customer_Regular/`: one source bust-up and eight expression crops, plus `asset_manifest.json`.
- `03_Character_Sprites/Customer_Regular/`: four static turnaround directions and three static poses. These are not animation frames.
- `05_Scene_Elements/Customer_Regular/`: four prop cutouts and five VFX cutouts.
- Seven source panel crops are kept in category-level `reference_panels/` locations; those preserve the original opaque board content.
- Twelve contact sheets are stored flat in `08_Contact_Sheets/`: five extraction previews and seven source-panel previews.
- The character manifest tracks 32 outputs total: 25 cutouts and seven opaque reference panels. Frame row content stays as reference only; no runtime animation sheet was fabricated.

## QC and source limitations

- The original source and archived copy have matching SHA-256 hashes. The extraction script uses native-size source regions and preserves visible source RGB; no generated or redrawn pixels were added.
- The board is flattened and has no alpha channel. A connected-color mask was used to make cutout backgrounds transparent; it cannot perfectly distinguish checkerboard from all pale shirt, skin, bag, and cup pixels. Thus all 25 cutouts and seven panel crops remain **REVIEW**, even when automated file, dimension, alpha, and source-pixel checks pass.
- The bust crop preserves the supplied shoulder/bust framing only. No lower body was reconstructed.
- Five labeled animation/action rows are present on the board (Idle, Walk, Order / Talk, Receive Drink, React / Thank), but frame timing, cell boundaries, pivots, and export dimensions are unspecified. Keep the original row panel as reference until production specifications are supplied.
- No clean scene background or standalone dialogue UI element is present.

See `official_customer_regular_extraction_qc.csv` for per-output automated checks and this asset's `asset_manifest.json` for source-region traceability.

