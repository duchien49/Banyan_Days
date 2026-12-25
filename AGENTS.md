<<<<<<< HEAD
# Banyan Days - PROJECT GUIDELINES

## 1. Project Overview

Project name: Banyan Days
=======
# START AGAIN - PROJECT GUIDELINES

## 1. Project Overview

Project name: Start Again
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Game engine: Godot 4.x

Game direction: 2D / 2.5D

Primary language: Follow the existing project code. Use GDScript or C# according to the current project.

## 2. Before Working

- Inspect the existing project structure.
- Read README.md.
- Read GAME VISION DOCUMENT.
- Read ART VISION DOCUMENT.
- Read GAME SYSTEM.
- Inspect project.godot.
- Identify the current Godot version.
- Understand existing scenes, scripts and assets.
- Do not make assumptions about undocumented game mechanics.

## 3. Art Direction

- Follow the existing Art Vision Document.
- Maintain consistent character proportions.
- Maintain a consistent color palette.
- Keep camera perspective consistent.
- Keep character identity consistent across animations.
- Do not randomly change the established art style.

## 4. Character Asset Requirements

- Create original game characters.
- Use transparent PNG backgrounds for standalone sprites.
- Avoid text, watermarks and unwanted objects.
- Keep consistent character scale.
- Keep animation frame dimensions consistent.
- Keep character pivots and ground positions consistent.
- Separate concept art from production assets.
- Store original generated images and prompts.

## 5. Asset Organization

Prefer the existing asset structure.

If these folders do not exist, use:

```text
assets/
  characters/
    player/
      concept/
      spritesheets/
      portraits/
    npc/
      concept/
      spritesheets/
      portraits/
    source/
    metadata/
```

Do not move existing assets without permission.

## 6. Animation

Design assets for:

- Idle
- Walk
- Run
- Interact
- Hit
- Additional animations defined by the game design.

Use separate sprite sheets for different animation states.

Verify frame count, frame dimensions, alignment and transparency.

## 7. 2.5D Requirements

- Preserve the project's established camera angle.
- Maintain coherent depth and perspective.
- Maintain consistent character scale.
- Avoid mixing incompatible 2D and 3D visual styles.
- Separate character sprites from 3D environmental objects where appropriate.

## 8. Development Rules

- Do not overwrite original assets.
- Do not delete existing files without approval.
- Do not install unnecessary plugins or dependencies.
- Explain major code changes.
- Test imported assets in Godot.
- Keep the project structure clean.

## 9. Git Safety

- Inspect git status before modifying files.
- Never run destructive Git commands without approval.
- Never commit or push without explicit permission.
