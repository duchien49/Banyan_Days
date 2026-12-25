# Pixel-Art Asset Production Specification

Use this as a production checklist. Project-specific values always take precedence.

## 1. Pixel integrity

- Work at the intended native resolution. Enlarge previews using nearest-neighbor/integer scaling only.
- Keep pixel clusters deliberate and consistent. Avoid mixed pixel scales, anti-aliased contours, soft brushes, blur, and accidental sub-pixel details.
- Use a restrained palette. A small prop often needs only a few material ramps; a character may need more, but avoid adding colors without a readability reason.
- Use a consistent outline policy: no outline, selective outline, or full outline. Match approved neighboring assets.
- Keep light direction and shadow language consistent across a scene.
- Use gradients only if the established style intentionally uses stepped pixel ramps; do not add smooth digital gradients by default.

## 2. Dimensions and scale

- Read tile size, sprite bounds, viewport scale, and import settings from the actual Godot project.
- Do not resize existing artwork to fit a guessed standard.
- When the project has no specification, propose a test asset and state its provisional dimensions before producing a full set.
- Use integer scale factors for previews and exports. Avoid arbitrary resampling.

## 3. Transparency and export

- Use PNG for runtime sprites and pixel-art UI elements.
- Use RGBA when transparency is required. Remove unwanted matte backgrounds and halos around transparent edges.
- Ensure transparent pixels do not contain visible fringe colors that create outlines/halos when imported.
- Do not use JPEG for sprites or tilesets.
- Keep editable/source files when available, separately from runtime exports.

## 4. Sprite sheets

For a sprite sheet, define before drawing:

- Frame width and height.
- Number of columns and rows.
- Frame order (for example, left-to-right, top-to-bottom).
- Animation name and playback direction.
- Pivot/anchor and baseline.
- Whether padding/margins are present and how Godot should slice the sheet.

All cells must have identical dimensions. Keep the character's feet/baseline and pivot consistent across frames unless the movement deliberately requires a change. Do not let parts of one frame spill into a neighboring cell. Check the first and last frames for clipping. Avoid extra ornamental borders, labels, or numbering inside runtime sheets.

If an image model cannot maintain cell-perfect consistency, generate a clean reference/concept first and create or clean individual frames separately. Do not deliver an unreliable grid as a final animated sheet.

## 5. Character and animation consistency

- Lock silhouette, head-to-body ratio, outfit, accessories, palette, outline, light direction, and pivot.
- Animate the pose, not the identity. Avoid changing garment details, hair shape, or body size between frames.
- Use the frame count and cycle timing already used by the project. Do not prescribe a default 4/6/8-frame cycle without checking.
- Check loops for foot sliding, sudden jumps, flicker, and inconsistent contact points.

## 6. Tilesets and environment pieces

- Check all edge connections and corner combinations.
- Maintain a consistent camera, perspective, scale, and ground plane.
- Distinguish base ground tiles from overlays, collision objects, foreground objects, and decorative elements.
- Verify repeat seams and avoid obvious repeated noise patterns.
- Keep interactable or collision-relevant objects visually distinct from decoration.

## 7. UI icons and portraits

- Make icons readable at the actual UI display size, not only when enlarged.
- Use consistent visual weight, padding, outline, and perspective across an icon family.
- Keep labels and dynamic numbers as editable UI text unless text is explicitly part of the artwork.
- Portraits should preserve the character's canonical design; vary expression without changing identity.

## 8. Final inspection

Inspect at both 100% and enlarged nearest-neighbor scale. Check:

- silhouette and visual hierarchy;
- one-pixel gaps, stray pixels, and accidental holes;
- palette consistency and material separation;
- edge quality and alpha halos;
- frame alignment, pivot, and clipping;
- tile seams and scene perspective;
- import appearance in Godot, not just in the image editor.
