#!/usr/bin/env python3
"""Render Samsung One UI headset art and shared noise-mode icons.

Samsung artwork is excluded from the repository license; see tools/samsung.
Run with Pillow and CairoSVG from any directory.
"""
from pathlib import Path
import sys
from PIL import Image, ImageOps
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
from headset_art import svg_icon, mode_icons

OUT = Path(__file__).resolve().parent
SAMSUNG = OUT.parents[2] / 'tools' / 'samsung'


def save(im, name):
    im.resize((96, 96), Image.Resampling.LANCZOS).save(OUT / (name + '.png'))


def headset_icons():
    families = {
        'round': ('ic_bluetooth_earbuds_left', 'ic_bluetooth_earbuds_right',
                  'ic_bluetooth_earbuds_case'),
        'stem': ('ic_bluetooth_earbuds_stem_left', 'ic_bluetooth_earbuds_stem_right',
                 'ic_bluetooth_earbuds_stem_case'),
        'classic': ('ic_tws_left_bud', 'ic_tws_right_bud', 'ic_tws_case'),
        'live': ('list_ic_bean', 'list_ic_bean', 'ic_bluetooth_earbuds_case'),
    }
    for family, names in families.items():
        for side, name in zip(('left', 'right', 'case'), names):
            im = svg_icon(SAMSUNG / (name + '.svg'))
            if family == 'live' and side == 'right':
                im = ImageOps.mirror(im)
            save(im, family + '-' + side)


if __name__ == '__main__':
    headset_icons()
    mode_icons(save)
