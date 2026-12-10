# Official Lâm (NPC-005) Source Image — Pre-extraction Analysis

**Character:** Lâm · `NPC-005` · Operations Partner  
**User-designated original:** `D:/Saved Games/download/Bảng nhân vật pixel art Lâm – NPC-005.png`  
**Archived source:** `StartAgain_Assets/00_Source_References/Lam/lam_official_npc005_operations_partner_board_2026-12-09.png`

## Source inventory

| Property | Value |
| --- | --- |
| Original filename | `Bảng nhân vật pixel art Lâm – NPC-005.png` |
| Dimensions | 1536×1024 px |
| Format / color mode | PNG / opaque RGB (`Format24bppRgb`) |
| Alpha | None; checkerboard is flattened into RGB |
| File size | 2,718,148 bytes |
| Aspect ratio | 1.5:1 |
| SHA-256 | `287ADB78ABB5FA906300CE59F18DCAF6B1BEFAD5FD04F8CAA1EB8965F3FA7599` |
| Archive comparison | Byte-identical to the supplied source |

## Visible material

- One bust portrait of Lâm; the portrait panel itself crops the character at the chest/shoulders.
- Eight existing bust-up expressions. The final expression includes a detached `!!` annotation; this annotation is not part of the face crop.
- Four turnaround views: front, right, back, and left.
- Eight labeled animation/action rows: Idle, Walk, Run, Interact, Talk, Review Document, Explain / Point, and Turn. The panel is retained intact because it does not specify dependable frame rectangles, timing, pivots, or runtime frame size.
- Three additional static poses: reviewing a document, thinking with arms folded, and explaining/gesturing.
- Five props/items: two phone-like devices, a clipboard, a marked map/document, and a pen.
- Five VFX drawings: dialogue bubble, question mark, exclamation mark, sparkles, and location pin.
- Twelve printed palette labels: `#2E2F4A`, `#3F4A6B`, `#6B7A9E`, `#A8B2C8`, `#D6D9E6`, `#2B2B2B`, `#8B735F`, `#B3997A`, `#E3DCC4`, `#7ABF6B`, `#9E5F5F`, and `#B0B0B0`.
- No clean scene background or reusable dialogue UI component.

## Processing limits and output organization

- Keep the archived source unchanged and crop only source pixels. No redraw, generative fill, resampling, palette changes, or fabricated expressions/poses/animation frames.
- The checkerboard has no source alpha channel. Standalone cutouts require approximate color-key segmentation and remain **REVIEW**; pale clothing, hair edges, skin, and the white paper/map may be affected.
- Keep character images directly inside the existing `01_Character_Portraits/Lam/`, `03_Character_Sprites/Lam/`, and `05_Scene_Elements/Lam/` category folders. Do not add child folders inside those character folders.
- Keep opaque reference panels at category-level `reference_panels/`, processing material in `07_Processed_Assets/`, and contact sheets flat in `08_Contact_Sheets/`.

