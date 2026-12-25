# Khách Vãng Lai (NPC-006) — Official Source Extraction and QC Handoff

**Source-board label:** `Khách Vãng Lai – NPC-006 | Walk-In Customer`  
**Source:** `D:/Saved Games/download/Bảng thiết kế NPC Khách Vãng Lai.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Walk_In_Customer/walk_in_customer_official_npc006_board_2026-12-09.png`  
**Source dimensions:** 1536×1024 px, opaque PNG (`Format24bppRgb`); checkerboard is part of the pixels.  
**Source SHA-256:** `7FF0C819215320CF87CCDB97914431BA8472111076C064803534B8BF29187544`

## Delivered assets

- `01_Character_Portraits/Walk_In_Customer/`: one bust portrait and eight source-present expression portraits, plus `asset_manifest.json`.
- `03_Character_Sprites/Walk_In_Customer/`: four static turnaround directions and three static poses. These are not animation frames.
- `05_Scene_Elements/Walk_In_Customer/`: five source props and five VFX cutouts.
- Seven opaque source-panel crops are stored in category-level `reference_panels/` locations.
- Twelve flat contact sheets are in `08_Contact_Sheets/`: five extraction previews and seven source-panel previews.
- The manifest traces 33 output files: 26 alpha-masked crops and seven opaque reference panels. The eight labeled action rows (Idle, Walk, Run, Interact, Talk, Receive Drink, React / Thank, Turn) remain reference material; no animation frames or timing were fabricated.

## QC and source limitations

- The archived source hash matches the user-supplied file. Every visible pixel in each extraction retains the source RGB value; no generated or redrawn pixels were added.
- The board is flattened and has no source alpha channel. Connected-color segmentation approximates its checkerboard. The pale hoodie and tote details may be mistaken for background; all cutouts remain **REVIEW** until checked on light and dark backgrounds.
- The `Turnaround` badge overlaps the top of the front-view hair in the source. Badge pixels were excluded from that sprite crop; any hair hidden behind the badge remains unavailable and was not reconstructed. This turnaround is **REVIEW**.
- The dialogue bust crop includes the phone shown at its lower-right edge. It preserves the supplied framing; no missing body was reconstructed.
- No clean environment background or standalone dialogue UI component is present.

See `official_walk_in_customer_extraction_qc.csv` for automated per-output checks and `01_Character_Portraits/Walk_In_Customer/asset_manifest.json` for source-region traceability.

