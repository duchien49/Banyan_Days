# Official “Khách Vãng Lai” (NPC-006) — Pre-extraction Analysis

**Source-board identifier:** `NPC-006` · `Walk-In Customer`  
**Display name:** Khách Vãng Lai  
**User-designated original:** `D:/Saved Games/download/Bảng thiết kế NPC Khách Vãng Lai.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Walk_In_Customer/walk_in_customer_official_npc006_board_2026-12-09.png`

## Source inventory

| Property | Value |
| --- | --- |
| Original filename | `Bảng thiết kế NPC Khách Vãng Lai.png` |
| Dimensions | 1536×1024 px |
| Format / color mode | PNG / opaque RGB (`Format24bppRgb`) |
| Alpha | None; checkerboard is flattened into RGB |
| File size | 2,770,361 bytes |
| Aspect ratio | 1.5:1 |
| SHA-256 | `7FF0C819215320CF87CCDB97914431BA8472111076C064803534B8BF29187544` |
| Archive comparison | Byte-identical to the supplied source |

## Visible material

- One bust-up dialogue portrait; the phone is visible at the lower-right edge of its source panel.
- Eight existing bust-up expression drawings. Detached punctuation and sweat marks are present in the expression panel; they remain in the opaque panel reference and are not added to face-only exports.
- Four turnaround drawings: front, right, back, and left.
- Eight labeled action rows: Idle, Walk, Run, Interact, Talk, Receive Drink, React / Thank, and Turn. The board appears to show repeated small poses per row, but exact cell bounds, pivots, frame timing, and runtime export dimensions are not specified.
- Three additional static poses.
- Five props/items: leaf tote bag, smartphone, takeaway drink, pink tote bag, and brown wallet.
- Five VFX drawings: dialogue bubble, question mark, exclamation mark, sparkles, and heart.
- Twelve printed palette labels: `#2B2220`, `#4A3A34`, `#8F6F5E`, `#F1EAE2`, `#A9B7D1`, `#3F4E6B`, `#5A6B7E`, `#D6C9AB`, `#8B8B8B`, `#A7A7A7`, `#C7E1E6`, and `#E6F1F7`.
- No clean environment background or reusable dialogue UI component.

## Processing limits and output organization

- Keep the archived source unchanged and extract only pixels already present. The source explicitly supplies `NPC-006`; no other personal name is implied.
- The checkerboard has no source alpha channel. Any transparency requires approximate connected-color segmentation. Pale hoodie, skin, tote bags, and drink details may resemble the checkerboard; inspect all cutout edges on light and dark backgrounds. Cutouts remain **REVIEW** unless manual pixel inspection can establish otherwise.
- Keep character assets directly in `01_Character_Portraits/Walk_In_Customer/`, `03_Character_Sprites/Walk_In_Customer/`, and `05_Scene_Elements/Walk_In_Customer/`, without child folders.
- Keep opaque source panel crops at category-level `reference_panels/`, processing material in `07_Processed_Assets/`, and contact sheets flat in `08_Contact_Sheets/`.

