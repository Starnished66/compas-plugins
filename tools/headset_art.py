"""Original headset line artwork shared by plugin asset generators."""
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


def mode_icons(save):
    for mode in ("off", "cancellation", "transparency", "adaptive"):
        im, d = canvas()
        if mode == "off":
            # A quiet, level waveform, in the same acoustic icon family.
            line(d, [(22, 48), (74, 48)], 7)
            save(im, mode)
            continue
        # Three acoustic wave bars, each icon makes a different operation visible.
        for x, y in ((30, 34), (48, 24), (66, 34)):
            line(d, [(x, y), (x, 96-y)], 7)
        if mode == "cancellation":
            # Clear a narrow corridor before laying the cancellation slash.
            d.line((18*SCALE, 77*SCALE, 78*SCALE, 19*SCALE), fill=(0, 0, 0, 0), width=17*SCALE)
            line(d, [(18, 77), (78, 19)], 6)
        elif mode == "transparency":
            line(d, [(12, 36), (5, 48), (12, 60)], 4)
            line(d, [(84, 36), (91, 48), (84, 60)], 4)
        else:
            line(d, [(15, 73), (28, 82), (68, 82), (81, 73)], 4)
            line(d, [(75, 68), (82, 73), (82, 82)], 4)
        save(im, mode)
