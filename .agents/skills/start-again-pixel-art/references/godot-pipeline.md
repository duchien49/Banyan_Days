# Godot Asset Pipeline Notes

This guide is deliberately version-aware: inspect the repository's `project.godot`, installed Godot version, and existing import settings before applying exact menu names or configuration keys.

## 1. Before export

- Confirm the target Godot major/minor version.
- Inspect existing asset directories and resource references.
- Determine whether the game uses individual sprites, Sprite2D/AnimatedSprite2D, SpriteFrames, TileSet/TileMapLayer, AtlasTexture, or another established workflow.
- Match the project's file naming and resource conventions.

## 2. Pixel filtering

Pixel art normally requires nearest-neighbor texture filtering to avoid blurry edges when scaled. Verify the effective setting at the project/node/import level rather than blindly changing a global setting. Match the current project version and existing scenes.

Also check that the viewport/window scaling uses integer-friendly scaling where possible. Do not modify display or stretch settings without checking the impact on the whole game.

## 3. Sprite sheet integration

For each sheet, provide:

- PNG file path;
- frame width and height;
- horizontal/vertical frame count;
- frame order and animation labels;
- playback FPS/loop expectation if known;
- pivot/offset guidance;
- whether transparent margins are included.

For `AnimatedSprite2D`, configure `SpriteFrames` according to the project's current approach. For atlas-based or TileSet workflows, preserve cell dimensions and padding expected by the existing resources.

## 4. TileSet integration

- Confirm tile size and atlas coordinates.
- Confirm terrain/autotile alternatives and bitmask/terrain conventions already used.
- Keep collision polygons aligned with the visual tile and at pixel-art-friendly coordinates.
- Separate decorative layers from collision and navigation logic where appropriate.

Do not invent collision geometry from appearance alone. Ask or infer from existing scene conventions.

## 5. Safe repository changes

- Save new art to a new path first.
- Avoid editing `.tscn`, `.tres`, scripts, or `project.godot` unless the user asks for integration or the task explicitly requires it.
- When integrating, make the smallest reversible change and explain the modified files.
- Never overwrite a current approved asset without explicit permission; create a new version instead.

## 6. Handoff report

Use this format:

```text
Asset: <name>
Source/concept: <path>
Runtime export: <path>
Format: PNG RGBA/RGB
Canvas/frame: <W x H>
Sheet: <columns x rows, frame order>
Pivot/baseline: <value or reference>
Godot node/resource: <if integrated>
Import/filter notes: <settings checked>
Validation: PASS / NEEDS REVISION
```

If the agent cannot run Godot or inspect the imported result, say so. Do not claim in-engine validation was performed.
