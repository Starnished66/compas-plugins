#!/usr/bin/env python3
"""Original product-informed contours, drawn by hand, not traced vendor art.
White 5 px round outlines match the AirPods masks. Run from any directory.
"""
from pathlib import Path
import sys
from PIL import Image, ImageOps
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
from headset_art import canvas, box, line, outline, mode_icons
OUT = Path(__file__).resolve().parent

def save(im, name):
    im.resize((96, 96), Image.Resampling.LANCZOS).save(OUT / (name + '.png'))

def curve(d, points, width=5):
    outline(d, points[0], list(zip(points[1::3], points[2::3], points[3::3])), width)

def tip(d):
    # Short angled nozzle and silicone tip, behind the inner lower cheek.
    curve(d, [(35,48),(29,47),(25,50),(23,55),(20,61),(23,66),(28,67),
              (32,68),(36,65),(38,61)])

for family in ('classic', 'live', 'pro', 'buds2', 'pro2', 'fe', 'stem'):
    im, d = canvas()
    if family == 'live':
        # Long kidney bean: convex outside, deeply scooped inner waist, no tip.
        curve(d, [(55,17),(70,16),(77,30),(73,46),(70,62),(58,78),(43,79),
                  (29,80),(22,70),(27,60),(31,53),(42,53),(44,43),
                  (46,34),(38,28),(43,21),(46,18),(50,17),(55,17)])
        line(d, [(56,27),(60,30)],3)
        line(d, [(37,67),(43,68)],3)
    elif family == 'stem':
        # Broad head and straight, tapered blade; distinct from AirPods' round stem.
        curve(d, [(41,19),(56,16),(70,23),(70,34),(70,42),(65,46),(60,48),
                  (58,58),(55,74),(52,80),(51,83),(39,79),(40,75),
                  (42,65),(46,52),(46,46),(35,46),(28,40),(29,31),
                  (30,25),(35,21),(41,19)])
        line(d, [(54,47),(46,74)],3)
        line(d, [(38,29),(44,27)],3)
    else:
        if family != 'pro2':
            tip(d)
        if family in ('classic','fe'):
            # Rounded triangular touch face and rubber wing rising at the crown.
            if family == 'classic':
                curve(d, [(33,35),(30,27),(35,19),(42,22),(48,18),(60,22),(68,32),
                          (80,46),(73,64),(60,69),(48,74),(34,64),(32,51),
                          (31,44),(31,40),(33,35)])
            else:
                curve(d, [(34,35),(33,27),(36,16),(41,15),(46,15),(43,26),(49,27),
                          (61,25),(72,33),(73,45),(74,60),(66,69),(54,70),
                          (41,71),(32,62),(31,51),(30,45),(32,39),(34,35)])
            if family == 'classic':
                curve(d, [(43,32),(49,28),(59,33),(64,41),(70,50),(62,59),(54,59),
                          (43,59),(37,48),(39,41),(40,37),(41,34),(43,32)],3)
            else:
                curve(d, [(44,32),(52,28),(63,35),(65,44),(68,53),(61,59),(53,59),
                          (45,59),(39,51),(39,43),(39,38),(41,34),(44,32)],3)
        elif family == 'pro':
            curve(d, [(38,27),(47,20),(62,23),(70,34),(80,47),(72,64),(61,69),
                      (48,75),(35,66),(32,52),(29,42),(31,33),(38,27)])
            curve(d, [(39,34),(49,27),(65,32),(68,42),(71,52),(63,60),(54,61),
                      (44,62),(35,54),(35,45),(35,41),(36,37),(39,34)],3)
        elif family == 'buds2':
            curve(d, [(42,25),(55,20),(69,29),(73,42),(79,56),(69,70),(55,71),
                      (41,73),(31,63),(31,49),(30,38),(33,29),(42,25)])
            line(d, [(60,32),(63,34)],3)
        else:
            # Broad asymmetric oval face; the short inner nozzle sits behind it.
            curve(d, [(34,43),(28,40),(23,43),(22,49),(20,55),(23,60),(29,61),
                      (32,61),(34,59),(36,56)])
            curve(d, [(47,23),(61,20),(74,30),(75,44),(77,58),(67,72),(54,74),
                      (41,76),(31,66),(30,54),(28,42),(34,27),(47,23)])
            # Small microphone mark leaves the outer touch surface uninterrupted.
            line(d, [(59,30),(63,33)],3)
    save(im, family+'-left')
    save(ImageOps.mirror(im), family+'-right')
    im, d = canvas()
    if family == 'classic':
        box(d,(11,29,85,70),19)
        line(d,[(15,46),(81,46)],4)
    elif family == 'stem':
        box(d,(17,20,79,78),17)
        line(d,[(21,42),(75,42)],4)
    else:
        # Compact rounded square clamshell, shallow domed lid over a deep base.
        curve(d, [(17,39),(17,28),(26,23),(38,23),(45,22),(51,22),(58,23),
                  (70,23),(79,28),(79,39),(79,46),(79,54),(78,61),
                  (77,70),(70,74),(59,74),(52,75),(44,75),(37,74),
                  (26,74),(19,70),(18,61),(17,54),(17,46),(17,39)])
        curve(d, [(19,44),(32,49),(64,49),(77,44)],4)
    line(d,[(46,61),(50,61)],3)
    save(im,family+'-case')
mode_icons(save)
