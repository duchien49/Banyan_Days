"""Draw the hand-pixelled Minh idle study. Run from the repository root."""
from pathlib import Path
import json
import struct
import zlib

ROOT = Path.cwd()
WORK = ROOT / "StartAgain_Assets/07_Processed_Assets/minh_official_source_working"
SPRITES = ROOT / "StartAgain_Assets/03_Character_Sprites/Minh"
PREVIEWS = ROOT / "StartAgain_Assets/08_Contact_Sheets/Minh"
REPORTS = ROOT / "StartAgain_Assets/09_Reports"

# Colors sampled from Minh's palette reference panel.
PALETTE = {
    ".": (0, 0, 0, 0),
    "o": (60, 59, 65, 255),
    "h": (62, 57, 57, 255),
    "H": (127, 103, 96, 255),
    "s": (221, 168, 148, 255),
    "S": (244, 232, 221, 255),
    "w": (238, 237, 238, 255),
    "g": (196, 196, 197, 255),
    "b": (69, 77, 86, 255),
}

# Each character is one native pixel. The outline, hair, jacket,
# backpack straps, trousers and shoes follow the front-view reference.
BASE = [
    "................",
    ".....oooooo.....",
    "....ohHHhhho....",
    "...ohHHhhhhho...",
    "..ohHHhhhhhhho..",
    "..ohhhhhhhhhho..",
    ".ohhhHhhhhhhhho.",
    ".ohhhsshhsshhho.",
    "..ohosSssSsso...",
    "...osSosSosso...",
    "...osSSssSSso...",
    ".....osssso.....",
    ".....obbbbo.....",
    "....obwwwwbo....",
    "...obgwwwwgbo...",
    "...osgwwwwgso...",
    "...osbwwwwbso...",
    "...osbggggbso...",
    "....oobbbboo....",
    ".....obobbo.....",
    ".....obobbo.....",
    ".....obobbo.....",
    "....owwoowwo....",
    "....ooo..ooo....",
]

def make_frames():
    middle = BASE.copy()
    middle[13] = "....obgwwgbo...."
    low = BASE.copy()
    low[1] = "." * 16
    low[2:13] = BASE[1:12]
    low[13] = ".....obbbbo....."
    frames = [BASE.copy(), middle.copy(), low, middle.copy()]
    assert all(len(frame) == 24 and all(len(row) == 16 for row in frame)
               for frame in frames)
    assert all(pixel in PALETTE for frame in frames for row in frame for pixel in row)
    return frames

def png_bytes(width, height, pixels):
    def chunk(kind, data):
        return (struct.pack(">I", len(data)) + kind + data
                + struct.pack(">I", zlib.crc32(kind + data) & 0xffffffff))
    raw = b"".join(b"\x00" + bytes(c for pixel in pixels[y * width:(y + 1) * width]
                                    for c in pixel) for y in range(height))
    header = struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)
    return (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header)
            + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))

def write_new(path, data):
    with path.open("xb") as f:
        f.write(data)

def main():
    frames = make_frames()
    pixels = [PALETTE[frames[f][y][x]]
              for y in range(24) for f in range(4) for x in range(16)]
    sprite = SPRITES / "sa_char_minh_idle_down_draft_v01.png"
    preview = PREVIEWS / "minh_idle_down_draft_v01_preview.png"
    source = WORK / "minh_idle_down_draft_v01.pixel.json"
    report = REPORTS / "minh_idle_down_draft_v01.md"
    for path in (sprite, preview, source, report):
        if path.exists():
            raise FileExistsError(path)
    write_new(sprite, png_bytes(64, 24, pixels))
    scale = 8
    enlarged = []
    for y in range(24 * scale):
        for x in range(64 * scale):
            color = pixels[(y // scale) * 64 + x // scale]
            if color[3] == 0:
                shade = 224 if (x // 8 + y // 8) % 2 else 244
                color = (shade, shade, shade, 255)
            enlarged.append(color)
    write_new(preview, png_bytes(64 * scale, 24 * scale, enlarged))
    metadata = {"status": "draft", "frame_size": [16, 24], "layout": [4, 1],
                "fps": 4, "loop": True, "anchor_proposal": [8, 24],
                "palette": PALETTE, "frames": frames,
                "reference": "StartAgain_Assets/03_Character_Sprites/Minh/character_minh_standing_front_official_v01.png"}
    write_new(source, json.dumps(metadata, indent=2, ensure_ascii=False).encode("utf-8"))
    note = """# Minh idle down — draft v01

Hand-pixelled style test for the downward idle animation. The front-view
turnaround and Minh palette panel are the visual references. The source
animation panel remains a reference; these four frames are newly drawn.

- PNG: `03_Character_Sprites/Minh/sa_char_minh_idle_down_draft_v01.png`
- Sheet: 64 × 24 px, four 16 × 24 px cells, left to right, no padding.
- Playback: 4 FPS, loop. Proposed ground anchor: (8, 24) in each cell.
- Editable pixel grid: `07_Processed_Assets/minh_official_source_working/minh_idle_down_draft_v01.pixel.json`
- Preview: `08_Contact_Sheets/Minh/minh_idle_down_draft_v01_preview.png`
- Status: DRAFT / REVIEW. Godot runtime validation remains pending.

For Godot 4, use AnimatedSprite2D with four 16 × 24 atlas regions and
nearest filtering. Keep the same ground anchor across frames. Test at
native scale before approving the remaining directions and states.
"""
    write_new(report, note.encode("utf-8"))
    print("Created draft sheet, preview, editable grid and handoff note.")

if __name__ == "__main__":
    main()
