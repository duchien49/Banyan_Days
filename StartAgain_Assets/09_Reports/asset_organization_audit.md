# Start Again Asset Organization Audit

**Audit date:** 2026-12-10  
**Scope:** all supported image files under the project root, with focused review of `StartAgain_Assets` and the seven character libraries.

## Summary

- Project image inventory: **502 images**, all currently inside `StartAgain_Assets`.
- Exact duplicate scan after cleanup: **0 duplicate groups**.
- Cleanup log: **56 redundant image copies removed across 51 SHA-256 groups**. Each removed file was byte-identical to its retained copy.
- Organization log: **192 images moved** into source, character, reference, palette, and contact-sheet folders.
- Official source boards: **7 of 7 archived copies exist and match the recorded SHA-256 hashes**.
- Character manifests: **7 of 7 present; every declared output file resolves**.
- Canonical character folders are flat: **no nested folders** under the character folders in categories 00, 01, 02, 03, 05, 07, and 08.
- No loose images remain at the root of the browsable category folders.
- No nested duplicate `StartAgain_Assets/StartAgain_Assets` tree or leftover `reference_panels` directory remains.
- No images were generated or altered during this audit. The source boards remain untouched.

## Character coverage

Counts below are image files directly inside each character folder. Category 01 also contains one `asset_manifest.json` per character. Category 07 also has separate technical workspaces at its root; these are not character deliverables.

| Character | 00 Sources | 01 Portraits | 02 Expressions | 03 Sprites / poses | 05 Scene elements | 07 Palette | 08 Contact sheets |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Minh | 1 | 1 | 16 | 13 | 2 | 1 | 11 |
| Hanh | 1 | 1 | 9 | 10 | 14 | 1 | 12 |
| Thu | 1 | 1 | 7 | 10 | 13 | 1 | 12 |
| Binh | 1 | 1 | 9 | 10 | 13 | 1 | 12 |
| Lam | 1 | 1 | 9 | 10 | 12 | 1 | 12 |
| Customer_Regular | 1 | 1 | 9 | 10 | 11 | 1 | 12 |
| Walk_In_Customer | 1 | 1 | 9 | 10 | 12 | 1 | 12 |

## Category details and gaps

- **00_Source_References:** one official source board per character. All seven archived board copies match their source hashes in `source_reference_manifest.json`.
- **01_Character_Portraits:** each character has one bust/dialogue portrait and a manifest. All seven manifests point to existing outputs.
- **02_Character_Expressions:** Hanh, Binh, Lam, Customer_Regular, and Walk_In_Customer each have 8 individual expression portraits plus one opaque source expression panel. Thu has 6 individual expressions plus its panel. Minh has 8 official expression crops and 8 older source-board crops; no expression panel is stored in this folder.
- **03_Character_Sprites:** the six NPCs each have four turnaround cutouts, three pose cutouts, and three opaque reference panels (10 files). Minh has four turnaround cutouts, six additional-pose cutouts, and three reference panels (13 files). The reference panels show source animation rows/poses and are not production animation sheets.
- **05_Scene_Elements:** Hanh has 7 prop and 5 VFX cutouts plus 2 source panels; Thu has 7 prop and 4 VFX cutouts plus 2 panels; Binh has 6 prop and 5 VFX cutouts plus 2 panels; Lam has 5 prop and 5 VFX cutouts plus 2 panels; Customer_Regular has 4 prop and 5 VFX cutouts plus 2 panels; Walk_In_Customer has 5 prop and 5 VFX cutouts plus 2 panels. **Minh has only the opaque prop and VFX source panels**; its small source icons were not cleanly isolated as individual cutouts.
- **04_Backgrounds:** empty. None of the character boards provides a clean standalone environment background.
- **06_UI_Assets:** empty. The dialogue screenshot remains a reference; no reusable UI element was extracted into this folder.
- **07_Processed_Assets:** one palette reference panel per character. Existing `*_working` folders remain technical processing workspaces; their files are not runtime assets.
- **08_Contact_Sheets:** each character has a contact-sheet folder; 83 contact-sheet images total.
- **09_Reports:** contains the inventory, source/extraction reports, this audit, and organization logs. `legacy/` preserves historical records.

The empty background and UI categories are intentional source-availability gaps. No per-character empty folders were added there because there are no character-owned images to place in those categories.

## Logs and inventory

- [Current image inventory CSV](source_image_inventory.csv)
- [Current image inventory summary](source_image_inventory_summary.md)
- [Exact duplicate removal log](exact_duplicate_image_removal_log.csv)
- [Organization move log](asset_organization_move_log.csv)

The duplicate log records removed path, retained path, SHA-256, and byte comparison. The move log records original and destination paths; all logged destination files exist and all moved-from paths are absent.

Processing script output paths were aligned with the character/category folders. The legacy Minh crop export no longer writes duplicate raw crop copies or overwrites the current portrait manifest; failed mask experiments stay inside their non-production workspace.
