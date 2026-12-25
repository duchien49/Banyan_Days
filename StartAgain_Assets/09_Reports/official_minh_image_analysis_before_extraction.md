# Official Minh Sprite Board — Pre-extraction Analysis

**Status:** Analysis complete; extraction from this board has not started.  
**Original supplied path:** `D:/download/Bảng sprite pixel art nhân vật Minh.png`  
<<<<<<< HEAD
**Archived byte-identical copy:** [`../00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png`](../00_Source_References/Minh/minh_official_sprite_board_2026-12-08.png)
=======
**Archived byte-identical copy:** [`../00_Source_References/minh_official_sprite_board_2026-12-08.png`](../00_Source_References/minh_official_sprite_board_2026-12-08.png)
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Source inspection

- Format: PNG; dimensions: **1536×1024 px**; pixel format: `Format24bppRgb`; file size: 2,682,720 bytes.
- SHA-256: `AC1C8F604A04810CE9B754839775E3AF3F5B093F77DCB8CA2161DBF0F93EF978`.
- The displayed checkerboard is **baked into opaque RGB pixels**. The source has no alpha channel. Do not treat it as real transparency or use a global color key without checking for lost shirt/skin pixels.
- The supplied image is now the official Minh source by the user's instruction. The older `assets/characters/player/concept/minh_master_design.png` remains untouched as a previous reference.

## Visible source regions

| Region | Approximate bounds in source | Visible material | Extraction notes |
| :--- | :--- | :--- | :--- |
| Turnaround | x≈19–747, y≈14–350 | Front, right, back, left full-body views | Four complete views with labels and panel border around them. Crop/mask each view independently; the back view includes the backpack. |
| Expressions | x≈768–1518, y≈14–351 | Eight bust-up expressions | Several have visible punctuation/effect marks near or over the hair. Preserve expressions exactly; separate a mark only when it is clearly detached. |
| Palette | x≈19–460, y≈364–540 | Color swatches | Source has swatches but no readable hex values. Sample source pixels; do not infer exact palette tokens from appearance alone. |
| Large portrait | x≈19–460, y≈551–1000 | Detailed three-quarter bust portrait | Highest-detail portrait source. It is clipped by the panel at the bottom and has the baked checkerboard behind it. |
| Animation examples | x≈468–1220, y≈364–1000 | Idle, walk, run, interact, talk, sit, get up, hurt, die rows; seven visible poses per row | These are visual examples, not yet a production spritesheet: frame boxes, pivots, timing, and exact runtime scale are not specified by the image. |
| Additional poses | x≈1217–1518, y≈364–713 | Six full-body poses | Source-backed concept poses; no animation timing is indicated. |
| Props / items | x≈1217–1518, y≈722–883 | Eight visible personal items | Crop the depicted items only; don't infer that every item is equipped or used in gameplay. |
| VFX / effects | x≈1217–1518, y≈890–1000 | Six icons, including punctuation and particles | Source-backed visual effects; keep separate from character art unless a mark overlaps the source expression. |

## Extraction limits and plan

1. Preserve the original source and the archived copy. All exports will record the source hash and pixel-coordinate region.
2. Crop the large portrait and expression busts first because dialogue portraits are the user's priority. The portrait crop should remain **REVIEW** until the checkerboard mask is inspected against hair, skin, shirt and shoulder edges.
3. Use source crops at native pixel dimensions; do not resize or redraw. Keep the large portrait's original lower crop and label that limitation.
4. Extract turnarounds, additional poses, props, and VFX as separate review assets when their silhouettes can be isolated without damaging source pixels. If safe masking fails, retain an opaque source crop and report it rather than claiming a transparent asset.
5. Treat the animation rows as source references until frame boundaries, pivots, and runtime timing are separately approved. Do not infer production frame dimensions from the presentation board.
6. No standalone background scene or dialogue UI component is shown. The checkerboard is a preview backdrop, not a game background or transparency layer.

---

This report is the required analysis checkpoint before processing the newly supplied official board. See the subsequent QC report for extraction results.
