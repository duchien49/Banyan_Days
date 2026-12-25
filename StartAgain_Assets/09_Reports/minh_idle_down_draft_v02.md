# Minh idle down — draft v02

Hand-pixelled style test for the downward idle animation. The front-view
turnaround and Minh palette panel are the visual references. The source
animation panel remains a reference; these four frames are newly drawn.

- PNG: `03_Character_Sprites/Minh/sa_char_minh_idle_down_draft_v02.png`
- Sheet: 64 × 24 px, four 16 × 24 px cells, left to right, no padding.
- Playback: 4 FPS, loop. Proposed ground anchor: (8, 24) in each cell.
- Editable pixel grid: `07_Processed_Assets/minh_official_source_working/minh_idle_down_draft_v02.pixel.json`
- Preview: `08_Contact_Sheets/Minh/minh_idle_down_draft_v02_preview.png`
- Status: DRAFT / REVIEW. Godot runtime validation remains pending.

For Godot 4, use AnimatedSprite2D with four 16 × 24 atlas regions and
nearest filtering. Keep the same ground anchor across frames. Test at
native scale before approving the remaining directions and states.
