#!/usr/bin/env python3
"""Original geometric headset glyphs. Regenerate with Python 3 and Pillow.

White RGBA masks are recolored by Compás. Coordinates describe our own simple
rounded shapes; no external artwork or symbol fonts are used. Supersampling
keeps the same two-pixel line weight at the smallest 24-pixel icon size.
"""
from pathlib import Path
import sys
from PIL import Image, ImageOps
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "tools"))
from headset_art import canvas, box, line, outline, mode_icons

OUT = Path(__file__).resolve().parent

def save(im, name):
    im.resize((96, 96), Image.Resampling.LANCZOS).save(OUT / (name + ".png"))

for family, end in (("stem", 81), ("short", 69)):
    im, d = canvas()
    # One closed contour: the rounded head flows into the stem without seams.
    outline(d, (48, 18), [
        ((61, 18), (68, 25), (68, 35)),
        ((68, 42), (62, 44), (62, 51)),
        ((62, 58), (62, end-8), (62, end-6)),
        ((62, end+2), (49, end+2), (49, end-6)),
        ((49, end-12), (49, 56), (49, 51)),
        ((49, 46), (43, 46), (38, 44)),
        ((22, 39), (24, 18), (48, 18)),
    ])
    box(d, (35, 27, 40, 34), 2, True)
    save(im, family + "-left")
    save(ImageOps.mirror(im), family + "-right")
    im, d = canvas()
    bottom = 78 if family == "stem" else 70
    box(d, (12, 25, 84, bottom), 17)
    line(d, [(16, 43), (80, 43)], 4)
    box(d, (45, 55, 51, 59), 2, True)
    save(im, family + "-case")

im, d = canvas()
# Rounded band meets the cup outlines at their outer top corners.
outline(d, (20, 51), [
    ((20, 30), (25, 17), (48, 17)),
    ((71, 17), (76, 30), (76, 51)),
])
box(d, (16, 47, 34, 79), 8)
box(d, (62, 47, 80, 79), 8)
save(im, "headset")

mode_icons(save)
