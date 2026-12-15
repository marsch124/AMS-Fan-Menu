#!/usr/bin/env python3
"""Makes the pictures of Settings > How it works.

The app draws every screen with invented values (--guide-pictures); this script cuts the parts the guide shows
out of those pictures, by day and by night, and puts them in App/Resources/Guide. Run it after a change to a screen:

    python3 Tools/guide-pictures.py ["path/to/AMS Fan Menu.app"]

No real data and no fan control: the picture mode only knows invented values and never talks to the helper.
"""
import os, subprocess, sys, tempfile
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "..", "App", "Resources", "Guide")
APP = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "build", "Build", "Products", "Release", "AMS Fan Menu.app")
SCALE = 3  # GuidePicture.pixelsPerPoint must match

# name in the guide: (picture of the picture mode, cut-out in points: left, top, right, bottom, or None for all)
PARTS = {
    "panel":       ("panel-timed", None),
    "choices":     ("panel-timed", (8, 182, 292, 260)),
    "myfollow":    ("panel-follow", (8, 258, 292, 358)),
    "forline":     ("panel-timed", (8, 280, 292, 322)),
    "graph":       ("graph-six", None),
    "point":       ("graph-point", (0, 0, 560, 330)),
    "helper":      ("panel-needs-ok", (6, 40, 294, 122)),
    "toohot":      ("panel-too-hot", (6, 40, 294, 106)),
    "happened":    ("settings-happened", (0, 0, 440, 330)),
    "checkup":     ("settings-whole", (0, 425, 440, 540)),
}

def font(size):
    for path in ("/System/Library/Fonts/Helvetica.ttc", "/System/Library/Fonts/SFNS.ttf"):
        if os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()

def menubar(folder, tag):
    """The two looks of the mark in the menu bar, each with its word."""
    a = Image.open(os.path.join(folder, f"menubar-mac-decides-{tag}.png")).convert("RGB")
    b = Image.open(os.path.join(folder, f"menubar-you-decide-{tag}.png")).convert("RGB")
    dark = tag == "night"
    back = (40, 40, 40) if dark else (245, 245, 245)
    ink = (235, 235, 235) if dark else (30, 30, 30)
    w, h = 300 * SCALE, 88 * SCALE
    image = Image.new("RGB", (w, h), back)
    draw = ImageDraw.Draw(image)
    f = font(12 * SCALE)
    for i, (mark, words) in enumerate(((a, "The Mac decides"), (b, "You decide"))):
        big = mark.resize((mark.width * 2, mark.height * 2), Image.LANCZOS)
        cx = (w // 4) * (1 + 2 * i)
        image.paste(big, (cx - big.width // 2, 6 * SCALE))
        tw = draw.textlength(words, font=f)
        draw.text((cx - tw / 2, 64 * SCALE), words, font=f, fill=ink)
    return image

def main():
    with tempfile.TemporaryDirectory() as folder:
        subprocess.run([os.path.join(APP, "Contents", "MacOS", "AMS Fan Menu"), "--guide-pictures", folder], check=True, timeout=240)
        os.makedirs(OUT, exist_ok=True)
        for tag in ("day", "night"):
            for name, (source, box) in PARTS.items():
                image = Image.open(os.path.join(folder, f"{source}-{tag}.png")).convert("RGB")
                if box:
                    image = image.crop(tuple(SCALE * v for v in box))
                path = os.path.join(OUT, f"guide-{name}-{tag}.png")
                image.save(path, optimize=True)
                print(f"{os.path.basename(path)}  {image.width // SCALE} x {image.height // SCALE} points")
            path = os.path.join(OUT, f"guide-menubar-{tag}.png")
            menubar(folder, tag).save(path, optimize=True)

if __name__ == "__main__":
    main()
