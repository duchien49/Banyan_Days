<<<<<<< HEAD
# Banyan Days — Asset Library Map
=======
# Start Again — Asset Library Map
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

All deliverable images are grouped by major asset category, then by character. Character folders are flat: keep the related images directly inside the character folder and do not add nested folders.

## Canonical groups

| Folder | Contents |
| --- | --- |
| `00_Source_References/<Character>/` | One untouched official source board per character. The shared `source_reference_manifest.json` stays at the category root and records archive paths and hashes. |
| `01_Character_Portraits/<Character>/` | Dialogue bust portrait and the character's `asset_manifest.json`. Individual expressions are stored in `02_Character_Expressions/`. |
| `02_Character_Expressions/<Character>/` | Individual expression portraits and the opaque expression source panel when one exists. Minh's older source crops are kept here with the official portraits and are labeled `source_crop`. |
| `03_Character_Sprites/<Character>/` | Turnaround cutouts, static poses, and their opaque source panels for animation rows, poses, and turnarounds. Source panels are identified by `reference` in their filenames. |
| `04_Backgrounds/` | Environment backgrounds. No clean background was extracted from the character boards. |
| `05_Scene_Elements/<Character>/` | Standalone props and VFX where extracted, plus the character's source prop/effect panels. Minh currently has only the two opaque reference panels; its source board's small prop/effect icons were not isolated as cutouts. |
| `06_UI_Assets/` | Reusable game UI. The dialogue screenshot remains a style reference; no reusable UI was extracted into this category. |
| `07_Processed_Assets/<Character>/` | Character-specific palette panels. Existing `*_working` folders remain processing workspaces for scripts and source-region crops, not runtime assets. |
| `08_Contact_Sheets/<Character>/` | Contact sheets for that character's extracted assets and source panels. |
| `09_Reports/` | Project-wide inventory, manifests, QC reports, and organization logs. `legacy/` holds superseded or unavailable historical material. |

Characters currently indexed: `Minh`, `Hanh`, `Thu`, `Binh`, `Lam`, `Customer_Regular`, and `Walk_In_Customer`.

## Source and review rules

- The folder name identifies the character; filenames distinguish portraits, expressions, sprites, props, VFX, and references.
- Do not move original source boards outside `00_Source_References/<Character>/` or modify their bytes.
- Character folders have no nested subfolders. Category folders such as `reference_panels/` have been removed after their images were sorted into the corresponding character folders.
- The source boards have checkerboards flattened into opaque RGB. Extracted cutouts retain source RGB but use approximate alpha masks; their quality remains **REVIEW**.
- Animation-row panels are references, not runtime sprite sheets. Frame bounds, timing, and pivots remain unspecified.
- Only byte-identical copies were removed. `exact_duplicate_image_removal_log.csv` records each removed path, retained path, SHA-256, and byte comparison. `asset_organization_move_log.csv` records image moves.
- The technical `07_Processed_Assets/*_working/` folders retain unique source crops and scripts. They are separate from the browsable character asset folders.
- See `09_Reports/asset_organization_audit.md` for the current per-character category counts, coverage checks, duplicate cleanup, and known gaps.
