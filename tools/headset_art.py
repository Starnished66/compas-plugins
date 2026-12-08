"""Shared headset artwork and licensed Fluent noise-mode icons."""
from io import BytesIO
from pathlib import Path
import cairosvg
from PIL import Image, ImageDraw

SIZE, SCALE = 96, 4

def canvas():
    im = Image.new("RGBA", (SIZE * SCALE, SIZE * SCALE))
    return im, ImageDraw.Draw(im)


def box(d, xy, radius=0, fill=False, width=5):
    xy = tuple(v * SCALE for v in xy)
    d.rounded_rectangle(xy, radius * SCALE, fill="white" if fill else None,
                        outline="white", width=width * SCALE)


def line(d, points, width=5):
    points = [(x * SCALE, y * SCALE) for x, y in points]
    d.line(points, fill="white", width=width * SCALE, joint="curve")
    r = width * SCALE / 2
    for x, y in (points[0], points[-1]):
        d.ellipse((x-r, y-r, x+r, y+r), fill="white")


def outline(d, start, curves, width=5):
    """Sample a continuous cubic outline at supersampled resolution."""
    points = [start]
    for c1, c2, end in curves:
        x0, y0 = points[-1]
        for step in range(1, 49):
            t = step / 48
            u = 1 - t
            points.append((u**3*x0 + 3*u*u*t*c1[0] + 3*u*t*t*c2[0] + t**3*end[0],
                           u**3*y0 + 3*u*u*t*c1[1] + 3*u*t*t*c2[1] + t**3*end[1]))
    # Round each sample before stroking to avoid Pillow float-joint artifacts.
    pixels = [(round(x * SCALE), round(y * SCALE)) for x, y in points]
    d.line(pixels, fill="white", width=width * SCALE)
    r = width * SCALE / 2
    for x, y in pixels:
        d.ellipse((x-r, y-r, x+r, y+r), fill="white")


def svg_icon(path, size=76):
    """Render a vendor SVG at its native proportions on the shared canvas."""
    svg = Path(path).read_text().replace("#212121", "#ffffff")
    png = cairosvg.svg2png(bytestring=svg.encode(),
                          output_width=size * SCALE, output_height=size * SCALE)
    glyph = Image.open(BytesIO(png)).convert("RGBA")
    glyph = glyph.crop(glyph.getbbox())
    im, _ = canvas()
    im.alpha_composite(glyph, ((im.width - glyph.width) // 2,
                               (im.height - glyph.height) // 2))
    return im


def fluent_icon(name):
    """Center a 76 px Fluent glyph alongside the original mode artwork."""
    return svg_icon(Path(__file__).parent / "fluent" / (name + ".svg"))


def mode_icons(save):
    for mode in ("off", "cancellation", "transparency", "adaptive"):
        if mode in ("cancellation", "transparency"):
            name = "headphones_sound_wave" if mode == "cancellation" else "mic_sparkle"
            save(fluent_icon(name), mode)
            continue
        im, d = canvas()
        if mode == "off":
            # An open power ring: noise processing disabled, without muting audio.
            outline(d, (32, 28), [
                ((8, 43), (19, 76), (48, 76)),
                ((77, 76), (88, 43), (64, 28)),
            ], 7)
            line(d, [(48, 20), (48, 46)], 7)
        else:
            for x, y in ((30, 34), (48, 24), (66, 34)):
                line(d, [(x, y), (x, 96-y)], 7)
            line(d, [(15, 73), (28, 82), (68, 82), (81, 73)], 4)
            line(d, [(75, 68), (82, 73), (82, 82)], 4)
        save(im, mode)
