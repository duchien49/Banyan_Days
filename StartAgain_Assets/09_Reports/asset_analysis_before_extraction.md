# Start Again — Source Image Analysis Before Extraction

**Status:** Analysis complete; source extraction has not started.  
**Scope:** All supported raster images found under `assets/`.  
**Full inventory:** [`source_image_inventory.csv`](source_image_inventory.csv)

This is the required pre-extraction snapshot. See [`asset_extraction_qc_report.md`](asset_extraction_qc_report.md) for the later mask test, source-crop outputs, and their limitations.

## 1. Scan summary

- 84 image files: 82 PNG and 2 JPG.
- 81 PNGs use an alpha-capable `Format32bppArgb` pixel format. Three images are opaque `Format24bppRgb` files: Minh's master design and the two JPG reference boards. Per-pixel alpha contents must still be checked for each extraction.
- No exact SHA-256 duplicates were found. Existing 1×/2× and review variants are related assets, not byte-identical duplicates.
- The inventory records filename, project path, dimensions, format, pixel format, alpha-channel availability, size, aspect ratio, SHA-256 and exact duplicate count.

## 2. Source image findings

| Source | Contents and use | Extraction limits |
| :--- | :--- | :--- |
| `assets/characters/player/concept/minh_master_design.png` — 1254×1254, PNG, opaque RGB | Canonical Minh design board. It contains a four-view character turnaround, eight bust-up expression drawings, animation examples, palette swatches, and a large half-body portrait. This is the authoritative source for Minh identity. | The board is flattened onto a background. The large half-body portrait is composited over a village scene and cropped at the lower edge. Expression busts are separate visual variants, but labels/symbols and the board background must be excluded with careful crop/mask work. Do not reconstruct hidden areas. |
| `assets/characters/player/portraits/minh_expressions.png` — 128×64, PNG, alpha-capable | Existing eight-cell expression atlas; each cell is 32×32. Suitable as a small expression/icon source. | Too small to upscale into a detailed bust portrait. Keep at native resolution if exported. |
| `assets/characters/player/portraits/minh_portrait.png` — 48×48, PNG, alpha-capable | Existing standalone Minh avatar. | Avatar-scale source; not sufficient for a large dialogue portrait without falsely implying recovered detail. |
| `assets/environment/concept/sa_master_style_reference.jpg` — 1024×682, opaque JPG | Composite rural-village scene, buildings, props, palette examples and character sprites; contextual style reference. | No clean isolated character or production tileset. JPEG compression and mixed visual layers make it unsuitable as a pixel-exact source for sprites. |
| `assets/environment/concept/sa_concept_props_sprites_reference.jpg` — 1024×768, opaque JPG | Composite concept sheet of environment, props, nature, and sample sprites. | Mixed-scale and compressed reference; use for analysis, not direct pixel-art export unless a crop is demonstrably clean and source-faithful. |
| `assets/characters/npc/thu/drafts/v01/concept/sa_char_thu_turnaround_16x24_v01.png` — 64×24, transparent PNG | Four 16×24 directions for Thu. The related idle/talk images are also 16×24 per frame. | No bust-up or face-detail source exists. Enlarging it would invent detail. Thu's dialogue portrait is **UNAVAILABLE** from current source material. |
| `assets/characters/npc/customer/drafts/v01/` | Reusable 16×24 customer sprite and response frames with a review sheet. | No named character identity or bust portrait to extract. Do not create individual customer portraits. |
| `assets/environment/style_test/` | Existing pixel language sheet and Camera A scene samples, including review-scale variants. | These are style/layout references. The samples are composite scenes, not source layers for clean production assets. |

The user's attached dialogue screenshot shows an unrelated anime-style character and interface. It informs portrait prominence and dialogue layout only; it is not a source of Minh artwork and does not change Start Again's pixel-art direction.

## 3. Visual category scan

- **Characters:** Minh has authoritative full turnaround, bust-up expression variations, and a composited half-body illustration. Thu and the generic customer have only small world sprites and poses.
- **Environments:** The two JPG concept references contain village exteriors, buildings, vegetation, props, and roads as flattened composites. The existing Camera A sample is a pixel-art layout test.
- **UI:** No standalone production UI images were found. Labels and panels embedded in the concept boards are presentation graphics; the user's dialogue screenshot remains a layout reference.
- **Other:** The existing art collection includes palettes, sprite turnarounds, animation sheets, and review/contact images. These are included in the CSV inventory and remain unmodified.

## 4. Quality and source-traceability decisions

1. Preserve every source file in place. Processing outputs belong under `StartAgain_Assets/` and must carry a source path and source region in their manifests.
2. The eight expression busts embedded in `minh_master_design.png` are eligible for crop-and-mask extraction as **REVIEW** assets. They may retain only the expressions visibly present in the source. Do not add new mouth shapes, eye directions, moods, or poses.
3. The large half-body Minh illustration may be exported only as an explicitly labeled **composite crop** unless background segmentation follows its visible silhouette without fabricating occluded pixels. Its lower crop remains incomplete.
4. The 48×48 avatar and 32×32 expression atlas can be copied/cropped at native resolution as small assets; neither can become a high-detail dialogue bust through upscaling.
5. There is not enough source material to extract a high-resolution Thu dialogue portrait. A higher-resolution source image showing Thu's approved face, hair, clothing, and intended crop is required.
6. Portrait drafts already present under `assets/characters/**/drafts/` are not source extractions and are not promoted by this report. They remain untouched and retain their draft status.

## 5. Next source-safe work

- Extract only the clearly visible Minh source material from the canonical design board, preserving its native resolution and expression set; generate a contact sheet and per-asset manifest that record original dimensions and source regions.
- Do not claim transparent isolation if the mask damages edge pixels or retains background. In that case, keep and label the original composite crop and report the limitation.
- Request a clean, larger Thu portrait reference before any detailed Thu portrait extraction.

---

**Analysis outcome:** Minh expression crops are feasible for source-faithful extraction with review. A detailed transparent Minh half-body cutout is uncertain because the only large source is a flattened composite. Detailed Thu dialogue portraits are unavailable from current source images.
