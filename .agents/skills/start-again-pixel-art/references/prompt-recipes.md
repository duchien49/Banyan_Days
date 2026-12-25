# Pixel-Art Prompt Recipes for Start Again

Replace bracketed values using the project documents and approved references. Never leave unknown camera, dimensions, or frame layout as if they were confirmed.

## 1. Character concept sheet

```text
Create a professional 2D pixel-art character concept sheet for the indie game Start Again.
Character: [canonical character name and approved description].
Purpose: [player character / NPC / shop owner / customer].
Camera and view: [exact project camera and required views].
Reference fidelity: preserve the supplied reference's identity, silhouette, hairstyle, clothing, accessories, proportions, palette, and outline treatment. Do not redesign these features.
Pixel-art treatment: deliberate pixel clusters, consistent pixel scale, crisp hard edges, restrained palette, clean silhouette, readable at native game resolution, nearest-neighbor pixel appearance.
Layout: [views/poses], each in its own clearly separated equal-size cell on a transparent background; no overlap between cells.
Lighting: [project reference direction]; use simple, consistent stepped shading.
Do not include: text, labels, watermark, signature, UI, perspective changes, blur, anti-aliasing, smooth gradients, painterly texture, photorealism, extra limbs, extra accessories, or cropped body parts.
Output target: [canvas size, individual sprite size, layout].
```

## 2. Single gameplay sprite

```text
Create one production-oriented 2D pixel-art sprite for Start Again.
Subject/action: [exact subject and pose].
View/perspective: [match the project camera exactly].
Scale: [native canvas dimensions] with [feet/baseline/pivot rule].
Style: match the supplied Start Again reference assets; preserve the established palette, outline weight, light direction, proportions, and pixel scale.
Background: fully transparent RGBA; no ground plane or cast shadow unless explicitly required.
Edges: crisp pixel clusters, no anti-aliasing, no blur, no sub-pixel smoothing.
Composition: entire subject visible, centered within the specified canvas, with consistent margins and no clipping.
No text, watermark, signature, border, extra props, or unrelated decoration.
```

## 3. Animation sheet

```text
Create a sprite sheet for the approved Start Again character reference.
Animation: [idle / walk / run / work / interact].
Exact grid: [columns] columns x [rows] rows; exactly [frame count] frames. Every cell is exactly [frame width] x [frame height] pixels. Read left-to-right, then top-to-bottom.
Maintain identical identity, silhouette, clothing, palette, outline, light direction, camera, scale, pivot, and baseline in every frame. Change only the body pose required for the animation.
No frame may overlap another. No labels, numbers, borders, gutters unless specifically requested, background, watermark, or cropped body parts.
Crisp deliberate pixel clusters; consistent pixel scale; hard edges; no blur or anti-aliasing.
If exact frame geometry cannot be guaranteed, create a single-frame pose reference instead of inventing an incorrectly aligned sheet.
```

## 4. Environment tile or building

```text
Create a cohesive 2D pixel-art environment asset for Start Again, a grounded contemporary Vietnamese rural/small-town business-life game.
Asset: [tile/building/road/shopfront/market stall/interior].
Camera and perspective: [exact project camera].
Native dimensions: [tile size or canvas size].
Gameplay role: [walkable ground / obstacle / interactable / decorative foreground / background].
Reference: match the supplied tiles and approved art direction in palette, pixel scale, outline, lighting, and perspective.
Design: clear shape language, readable at native scale, plausible materials and restrained setting-specific details.
Edges: [seamless on specified sides / standalone object].
No perspective mixing, soft gradients, anti-aliasing, blur, photorealism, text, watermark, or unrelated objects.
```

## 5. Small prop or inventory icon

```text
Create a single [prop/item] pixel-art asset for Start Again.
Function: the player should recognise it as [gameplay meaning] at [display size].
View: [match project camera/icon family].
Canvas: [W x H], centered with [padding].
Palette and outline: match the approved Start Again icon/prop references.
Silhouette first; use only details that survive at native size. Crisp pixel clusters, no anti-aliasing, no blur.
Background: transparent. No text, letters, numbers, watermark, signature, drop shadow, or extra props unless requested.
```

## 6. Negative prompt / rejection list

Use only where the image tool supports negative prompts:

```text
anti-aliased edges, smooth vector curves, blurry pixels, soft focus, painterly texture, photorealism, 3D render, inconsistent pixel size, inconsistent character proportions, changing outfit, changing hairstyle, mismatched perspective, smooth gradient, excessive glow, noisy dithering, stray pixels, cropped subject, merged sprite cells, uneven cell dimensions, text, watermark, signature, border, unwanted background, extra objects
```

## 7. Reference-lock instruction

When the tool accepts reference images, add:

```text
Treat the supplied approved reference as the source of truth. Preserve identity and design features exactly. Only change [the one requested variable]. Do not reinterpret, embellish, or replace the established art direction.
```
