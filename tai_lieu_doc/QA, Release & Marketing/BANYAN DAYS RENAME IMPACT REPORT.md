# Banyan Days rename impact report

## Scope and outcome

The official title is Banyan Days. The official tagline is “A Place to Begin Again.” The secondary marketing tagline is “Build a Life. Rebuild What Matters.” The target GitHub repository name is Banyan-Days.

Active design, narrative, art, technical, and marketing documents now use the new title. The art prototype HUD and runtime window title use Banyan Days. No production menu, splash screen, credits, or playable game implementation exists in this checkout. No gameplay logic or original assets were changed.

The root project.godot is a directory containing an empty placeholder. The runnable art prototype is in tai_lieu_doc/Art & Assets/Prototype/GodotArtStyle. Its feature declaration is Godot 4.2. The available executable used for validation was Godot 4.5.1.

## Compatibility and preserved identifiers

- The prototype project name is Banyan Days. Its custom user-data directory points to the previous Windows location, Godot/app_userdata/Start Again - Art Style Prototype, to preserve existing data. The runtime window title includes the prototype label.
- The save specification retains user://saves/slot_01.json, its backup and temporary paths, and user://settings.cfg. No save implementation or migration was found.
- StartAgain_Assets, asset filenames, manifest paths, processing scripts, and existing IDs remain unchanged.
- The prototype scene, script path, node names, and resource IDs remain unchanged. No production namespaces, package IDs, or export presets were found.
- Historical decision and meeting records, bug records, survey titles and links, legacy asset reports, audio filenames, and internal skill paths retain their original context.

## Potential breaking changes

- The custom user-data path was verified on Windows. Check the legacy data location on other operating systems before distributing the prototype there.
- A GitHub rename can affect clone URLs, badges, raw links, external automation, and documentation. Follow the repository checklist after separate authorization.
- Public-facing artwork or marketing assets outside this checkout may need updating. None were modified here.
- The root project is not yet buildable. Production save compatibility and export behavior cannot be verified until those systems exist.

## Validation

- Passed a clean Godot 4.5.1 headless editor import and runtime launch using a temporary copy of the prototype.
- Passed a headless scene-load check. The runtime window title was Banyan Days - Art Style Prototype, and the user-data directory still ended in Start Again - Art Style Prototype. The project name is now Banyan Days.
- The scene loads its existing Main.gd reference. The prototype draws its art in code and does not load the external asset library.
- Compared the save specification and retained the existing paths and schema. No runtime save/load implementation or automated save tests were available.
- Compared Markdown link destinations in 56 modified documents and found no changes. The whitespace check passed with Markdown hard-break spaces excluded.
- No export preset or production project exists, so a clean distributable build was not possible. No automated test suite was found. The default Git whitespace check flags existing Markdown hard-break spaces on edited lines.
- The remaining old-name references are deliberate technical identifiers, historical records, survey titles, internal skill instructions, or generated workspace material. The repository rename checklist covers external references that require follow-up.

## Git baseline and rollback

The requested local branch is chore/rename-to-banyan-days, created from main at 59653ee9a706619b3176d0163fb423aac8ceb14f. No commit or push was made. The remote was left unchanged.

The working tree already contained the following changes before this task. The pre-existing skills-lock.json SHA-256 was 644B8C2B456C02799A9196BABA75E23584BBB475823814E89B7205499AB38EAC. They were left untouched.

     M skills-lock.json
    ?? .agents/skills/asset-gen/
    ?? .agents/skills/engine-guide/
    ?? StartAgain_Assets/03_Character_Sprites/Minh/sa_char_minh_idle_down_draft_v01.png
    ?? StartAgain_Assets/03_Character_Sprites/Minh/sa_char_minh_idle_down_draft_v02.png
    ?? StartAgain_Assets/07_Processed_Assets/minh_official_source_working/draw_minh_idle_down_draft_v01.py
    ?? StartAgain_Assets/07_Processed_Assets/minh_official_source_working/draw_minh_idle_down_draft_v02.py
    ?? StartAgain_Assets/07_Processed_Assets/minh_official_source_working/minh_idle_down_draft_v01.pixel.json
    ?? StartAgain_Assets/07_Processed_Assets/minh_official_source_working/minh_idle_down_draft_v02.pixel.json
    ?? StartAgain_Assets/08_Contact_Sheets/Minh/minh_idle_down_draft_v01_preview.png
    ?? StartAgain_Assets/08_Contact_Sheets/Minh/minh_idle_down_draft_v02_preview.png
    ?? StartAgain_Assets/09_Reports/minh_idle_down_draft_v01.md
    ?? StartAgain_Assets/09_Reports/minh_idle_down_draft_v02.md
    ?? graphify-out/

All tracked files listed below were clean at the baseline. Their original versions remain in the recorded commit. To roll back, review the task-only diff and restore only the listed tracked files from that commit. Preserve the pre-existing changes above. The two new documents can be handled separately with approval. Switching branches alone does not undo working-tree edits.

## Recommended commit message

chore: rename game brand to Banyan Days

## Modified files

- `AGENTS.md`
- `README.md`
- `StartAgain_Assets/README_ASSET_LIBRARY.md`
- `tai_lieu_doc/Art & Assets/ANIMATION GUIDE.md`
- `tai_lieu_doc/Art & Assets/ART ASSET PRODUCTION PHASES.md`
- `tai_lieu_doc/Art & Assets/ART STYLE PROTOTYPE REPORT.md`
- `tai_lieu_doc/Art & Assets/ART VISION DOCUMENT.md`
- `tai_lieu_doc/Art & Assets/ASSET ACCEPTANCE CHECKLIST.md`
- `tai_lieu_doc/Art & Assets/ASSET REGISTRY.md`
- `tai_lieu_doc/Art & Assets/CHARACTER DESIGN GUIDE.md`
- `tai_lieu_doc/Art & Assets/COLOR PALETTE GUIDE.md`
- `tai_lieu_doc/Art & Assets/ENVIRONMENT DESIGN GUIDE.md`
- `tai_lieu_doc/Art & Assets/Prototype/GodotArtStyle/Main.gd`
- `tai_lieu_doc/Art & Assets/Prototype/GodotArtStyle/project.godot`
- `tai_lieu_doc/Art & Assets/TECH ART GUIDE.md`
- `tai_lieu_doc/Art & Assets/UI VISUAL GUIDE.md`
- `tai_lieu_doc/Art & Assets/VISUAL STYLE GUIDE.md`
- `tai_lieu_doc/Game Vision & Game Design/ĐẶC TẢ USE CASE.md`
- `tai_lieu_doc/Game Vision & Game Design/FEATURE SPECIFICATION.md`
- `tai_lieu_doc/Game Vision & Game Design/GAME CORE AND CORE EXPERIENCE.md`
- `tai_lieu_doc/Game Vision & Game Design/GAME DESIGN DOCUMENT (GDD).md`
- `tai_lieu_doc/Game Vision & Game Design/GAME SYSTEM.md`
- `tai_lieu_doc/Game Vision & Game Design/GAME VISION DOCUMENT.md`
- `tai_lieu_doc/Game Vision & Game Design/LỜI MỞ ĐẦU.md`
- `tai_lieu_doc/Game Vision & Game Design/MVP SCOPE DOCUMENT.md`
- `tai_lieu_doc/Narrative & Worldbuilding/CHARACTER DOCUMENT.md`
- `tai_lieu_doc/Narrative & Worldbuilding/GDD - Quê Khởi Nghiệp.md`
- `tai_lieu_doc/Narrative & Worldbuilding/LOCATION LEVEL DESIGN DOCUMENT.md`
- `tai_lieu_doc/Narrative & Worldbuilding/NARRATIVE DESIGN DOCUMENT.md`
- `tai_lieu_doc/Narrative & Worldbuilding/NPC DATABASE.md`
- `tai_lieu_doc/Narrative & Worldbuilding/STORY INTEGRATION DOCUMENT.md`
- `tai_lieu_doc/Narrative & Worldbuilding/STORY.md`
- `tai_lieu_doc/Narrative & Worldbuilding/WORLD BUILDING DOCUMENT.md`
- `tai_lieu_doc/Production & Project Management/BUDGET PLAN.md`
- `tai_lieu_doc/Production & Project Management/CHANGE REQUEST SCOPE CONTROL.md`
- `tai_lieu_doc/Production & Project Management/PRODUCTION BOARD.md`
- `tai_lieu_doc/Production & Project Management/PRODUCTION ROADMAP.md`
- `tai_lieu_doc/Production & Project Management/RISK REGISTER.md`
- `tai_lieu_doc/Production & Project Management/TEAM CAPACITY PLAN.md`
- `tai_lieu_doc/Production & Project Management/TRAINING PLAN.md`
- `tai_lieu_doc/QA, Release & Marketing/BANYAN DAYS RENAME IMPACT REPORT.md`
- `tai_lieu_doc/QA, Release & Marketing/MARKETING ASSET PLAN.md`
- `tai_lieu_doc/QA, Release & Marketing/PLATFORM BUILD REQUIREMENTS.md`
- `tai_lieu_doc/QA, Release & Marketing/PLAYTEST REPORT TEMPLATE.md`
- `tai_lieu_doc/QA, Release & Marketing/POST-LAUNCH PLAN.md`
- `tai_lieu_doc/QA, Release & Marketing/QA TEST PLAN.md`
- `tai_lieu_doc/QA, Release & Marketing/RELEASE CHECKLIST.md`
- `tai_lieu_doc/QA, Release & Marketing/STORE PAGE SPECIFICATION.md`
- `tai_lieu_doc/QA, Release & Marketing/TEST CASE TEST CHECKLIST.md`
- `tai_lieu_doc/Technical & Programming/BUILD AND EXPORT GUIDE.md`
- `tai_lieu_doc/Technical & Programming/DATA STRUCTURE AND DATABASE DESIGN.md`
- `tai_lieu_doc/Technical & Programming/DIALOGUE AND QUEST ARCHITECTURE.md`
- `tai_lieu_doc/Technical & Programming/GITHUB REPOSITORY RENAME CHECKLIST.md`
- `tai_lieu_doc/Technical & Programming/GODOT TRAINING & KNOWLEDGE PLAN.md`
- `tai_lieu_doc/Technical & Programming/INPUT AND INTERACTION SPECIFICATION.md`
- `tai_lieu_doc/Technical & Programming/SAVE LOAD SPECIFICATION.md`
- `tai_lieu_doc/Technical & Programming/SCENE AND NODE STRUCTURE.md`
- `tai_lieu_doc/Technical & Programming/SOFTWARE ARCHITECTURE DOCUMENT.md`
- `tai_lieu_doc/Technical & Programming/TECHNICAL DESIGN DOCUMENT.md`
- `tai_lieu_doc/Technical & Programming/UI SYSTEM ARCHITECTURE.md`
- `tai_lieu_doc/Technical & Programming/VERSION CONTROL GUIDE.md`
