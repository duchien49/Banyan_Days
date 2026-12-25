# Official Binh Source Image — Pre-extraction Analysis

**Character:** Bình · `NPC-002` · delivery driver  
**User-designated original:** `D:/Saved Games/download/Bảng nhân vật pixel Bình — Tài xế giao hàng.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Binh/binh_official_delivery_board_2026-12-08.png`

## Source metadata

- PNG, **1536×1024 px**, opaque RGB (`Format24bppRgb`), 2,791,806 bytes.
- SHA-256: `83D2ABD85B1C31548C41B363B587A607E56B74BF4B3B0F55E828E7C6810455C8`.
- The archived project copy matches the user-supplied image byte for byte.
- The checkerboard is baked into RGB pixels; the source has no alpha channel.

## Visible material

- One large three-quarter bust portrait. Its lower body is clipped by the panel boundary.
- Eight existing bust-up expressions. Several have detached marks (tear, exclamation, or breath puff); portrait extraction keeps the character component and does not invent expression details.
- Four turnaround views: front, right, back, and left.
- An animation reference panel labeled Idle, Walk, Run, Interact, Talk, Receive Goods, Check Receipt, and Turn. It remains an opaque panel because exact frame rectangles, pivots, and timings are not specified.
- Three additional poses: carrying a parcel, checking a receipt, and a back view with delivery bag.
- Six small item drawings: parcel, receipt, smartphone, delivery backpack, motorcycle helmet, and scooter.
- Five clean VFX drawings in the labeled panel: dialogue bubble, question mark, exclamation mark, sparkles, and location pin. A tear and breath-puff mark also appear beside two expression portraits; they remain in the opaque expression panel because the tiny marks do not separate cleanly from the flattened checkerboard.
- A 12-swatch palette panel with printed labels: `#2F2E3A`, `#4A5D7A`, `#6F8CB8`, `#D9D9D9`, `#F4C9A9`, `#8B705F`, `#2B3A47`, `#3F4F6B`, `#9CA3AF`, `#5E6B8A`, `#8A9EB3`, and `#C0C6D4`.
- No clean environment background or standalone game UI component.

## Processing limits

- Crops will retain native source pixels and proportions. No upscaling, redraw, recoloring, inpainting, or fabricated animation frames will be used.
- Standalone cutouts use a checkerboard color mask and remain **REVIEW** because the source does not provide ground-truth transparency. Inspect light clothing, hair gaps, detached expression marks, small props, and the scooter edges on contrasting backgrounds.
- The opaque source panels remain available in category-level `reference_panels/` folders for comparison. Character PNGs will be placed directly inside `01_Character_Portraits/Binh/`, `03_Character_Sprites/Binh/`, and `05_Scene_Elements/Binh/`; those `Binh` folders will have no nested directories.


