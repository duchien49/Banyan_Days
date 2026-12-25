# Official “Khách quen” Archetype — Pre-extraction Analysis

**Source-board identifier:** `npc_customer_regular` · MVP Gameplay Archetype  
**Individual name/NPC number:** Not supplied; none assigned  
**User-designated original:** `D:/Saved Games/download/Bảng thiết kế NPC khách quen pixel art.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Customer_Regular/customer_regular_official_mvp_gameplay_archetype_board_2026-12-09.png`

## Source inventory

| Property | Value |
| --- | --- |
| Original filename | `Bảng thiết kế NPC khách quen pixel art.png` |
| Dimensions | 1536×1024 px |
| Format / color mode | PNG / opaque RGB (`Format24bppRgb`) |
| Alpha | None; checkerboard is flattened into RGB |
| File size | 2,732,658 bytes |
| Aspect ratio | 1.5:1 |
| SHA-256 | `E2FE7F2F8473A9EA62C6F0CA0880F06A3003BB8BF70956E638892D8D2903205B` |
| Archive comparison | Byte-identical to the supplied source |

## Visible material

- One bust portrait; the source panel crops the figure around the chest/shoulders.
- Eight existing bust-up expressions. Detached punctuation, sweat, and motion marks stay with the source expression panel and are not attributed to face cutouts.
- Four turnaround views: front, right, back, and left.
- Five labeled animation/action rows: Idle, Walk, Order / Talk, Receive Drink, and React / Thank. Preserve the panel as reference because frame bounds, timing, pivots, and runtime sheet size are unspecified.
- Three additional static poses: holding a drink, looking at a phone, and folded arms.
- Four props/items: tote bag, smartphone, wallet, and takeaway drink cup.
- Five VFX drawings: dialogue bubble, question mark, exclamation mark, sparkles, and heart.
- Twelve printed palette labels: `#2E2E2E`, `#4A3F3A`, `#8F7F6B`, `#D9C9B1`, `#A7A7A7`, `#5B5B6B`, `#1F1F1F`, `#6B6B6B`, `#C4C4C4`, `#B9A390`, `#8D6B5A`, and `#E6E6E6`.
- No clean environment background or reusable dialogue UI component.

## Processing limits and output organization

- Keep the archived source unchanged and extract only pixels already present. Do not create a personal name, NPC code, missing expression, pose, or animation frame.
- The checkerboard has no source alpha channel. Approximate segmentation is required and all transparent cutouts remain **REVIEW**; inspect hair edges, the pale shirt/tote/cup, skin, and wallet boundaries.
- Keep character assets directly in the existing `01_Character_Portraits/Customer_Regular/`, `03_Character_Sprites/Customer_Regular/`, and `05_Scene_Elements/Customer_Regular/` folders, without child folders.
- Keep opaque reference panels at category-level `reference_panels/`, processing material in `07_Processed_Assets/`, and contact sheets flat in `08_Contact_Sheets/`.

