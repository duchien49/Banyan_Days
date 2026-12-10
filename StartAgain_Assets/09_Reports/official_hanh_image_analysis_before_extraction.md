# Official Cô Hạnh Source Image — Pre-extraction Analysis

**Character:** Cô Hạnh · `NPC-003` · Market Coordinator  
**User-designated original:** `D:/Saved Games/download/Bảng nhân vật pixel art Cô Hạnh.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Hanh/hanh_official_market_coordinator_board_2026-12-08.png`

## Source metadata

- PNG, **1536×1024 px**, opaque RGB (`Format24bppRgb`), 2,773,140 bytes.
- SHA-256: `E9AF59504C1E4F3E5D18541375CA147728DDCC018B31E5289B645EA025189CBA`.
- The archived project copy matches the supplied image byte for byte.
- The checkerboard is baked into RGB pixels; there is no source alpha channel.

## Visible material

- One large three-quarter bust portrait. The lower torso is clipped by the panel boundary.
- Eight existing bust-up expressions. Detached punctuation/speech marks in the expressions panel are not part of the isolated face crops.
- Four turnaround views: front, right, back, and left.
- An animation reference panel labeled Idle, Walk, Run, Interact, Talk, Give Info, Point, and Turn. It remains an opaque panel because exact frame rectangles, pivots, and timing are unspecified.
- Three additional poses: carrying a produce basket, checking a clipboard, and folded arms.
- Seven props: produce basket, clipboard, tote bag, paper stack, conical hat, leafy greens, and produce crate.
- Five VFX drawings: dialogue bubble, question mark, exclamation mark, sparkles, and location pin.
- A 12-swatch palette panel with printed labels: `#4B3B5B`, `#6A5B7A`, `#8B7595`, `#B9A9C6`, `#E6D8E6`, `#4A4AAA`, `#2F2F2F`, `#6F6F6F`, `#A89F9F`, `#D4C9C9`, `#8B5E72`, and `#C9A87B`.
- No clean environment background or standalone game UI component.

## Processing limits

- Crops will preserve native source pixels and proportions. No upscaling, redraw, recoloring, inpainting, or fabricated animation frames will be used.
- Standalone cutouts use a checkerboard color mask and remain **REVIEW** because the source provides no ground-truth transparency. Inspect the gray hair edges, pale tote, skin and shirt boundaries, small produce items, and VFX marks on contrasting backgrounds.
- Opaque source panels remain at category-level `reference_panels/` locations. Character PNGs will be directly inside `01_Character_Portraits/Hanh/`, `03_Character_Sprites/Hanh/`, and `05_Scene_Elements/Hanh/`, with no child folders in those character directories.


