# Official Thu Character Board — Pre-extraction Analysis

**Status:** Pre-extraction analysis complete.  
**Original supplied path:** `D:/Saved Games/download/Bảng nhân vật pixel art Thu.png`  
**Archived byte-identical copy:** `../00_Source_References/thu_official_character_board_2026-12-08.png`

## Source inspection

- Format: PNG; dimensions: **1535×1024 px**; pixel format: `Format24bppRgb`; file size: **2,517,544 bytes**.
- SHA-256: `A8E9A6700506969C64F4CD29787737C0D65CFD212C70E892C3FA5CB618AEB30F`.
- The archived project copy has the same SHA-256 as the supplied original.
- The checkerboard is baked into opaque RGB pixels. The image has no usable alpha channel. A color key could remove pale skin, shirt, paper, and bag details; use perimeter-connected segmentation and keep every result in REVIEW.
- The title identifies Thu as `NPC-001`, `npc_thu`, and a local agricultural supplier. Preserve this identity; do not infer additional story or gameplay behaviors from the board.

## Visible source regions (approximate)

| Region | Approximate bounds | Source material | Extraction notes |
| :--- | :--- | :--- | :--- |
| Header | x≈15–625, y≈7–45 | Character ID and role text | Reference only; not a game UI asset. |
| Turnaround | x≈15–770, y≈45–393 | Front, right, back, left standing views | Four views with labels. Crop each with margin; keep the side bag and footwear. |
| Expressions | x≈786–1519, y≈47–393 | Six bust expressions, three columns by two rows | Six existing faces; the lower row is close to the panel edge. Do not invent additional expressions. |
| Color palette | x≈15–483, y≈404–606 | Twelve labeled color swatches | Printed hex labels are available; preserve the panel and sample swatch centers before recording palette values. |
| Large portrait | x≈15–483, y≈610–998 | Detailed bust portrait | Highest-detail dialogue portrait. Lower torso is clipped by the panel edge. |
| Animation examples | x≈492–1196, y≈404–998 | Idle, walk, run, interact, talk, receive/hand over goods, check receipt, turn | Eight labeled rows with visible poses. The board does not provide precise frame boxes, pivots, timing, or runtime frame dimensions. |
| Additional poses | x≈1201–1519, y≈404–666 | Three full-body poses | Source poses include carrying a produce crate, checking paper, and folded arms. |
| Props / items | x≈1201–1519, y≈674–887 | Seven icons | Crate, receipt, ledger/book, tote bag, leafy greens, tomatoes, cucumbers. Small source details require close mask review. |
| VFX / effects | x≈1201–1519, y≈892–1004 | Four icons | Speech bubble, check mark, question mark, sparkles. Keep separate from character art. |

## Extraction plan and limits

1. Preserve the archived source and record all asset crops by pixel coordinates.
2. Process the main dialogue portrait and six existing expressions first.
3. Extract the four turnaround views, three additional poses, and seven small prop icons only from source pixels; retain the flattened source panels alongside them.
4. Preserve the eight animation rows as an opaque reference panel. Do not create runtime animation frames or infer frame rate, pivots, or exact cell dimensions.
5. Preserve the four VFX icons and palette panel as references; any icon cutout remains REVIEW because the background is baked into RGB.
6. No standalone classroom/environment background or dialogue UI component is shown.

This report records the source before extraction. See the QC report for exported assets, source-pixel checks, and known limitations.
