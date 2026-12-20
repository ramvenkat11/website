"""Draws the social card html/images/og17.png (1200x630): the wordmark from gen/wordmark.py,
the home page heading (which is the tagline), and the address. Run with the system python3 (needs PIL)."""
from PIL import Image, ImageDraw, ImageFont, ImageChops
import math
import os
from wordmark import draw_wordmark
W, H = 1200, 630
OUT_NAME = "og17.png"
BASE = (9, 15, 29); GLOW = (28, 48, 93); INK = (238, 243, 251); MUTED = (138, 154, 182)
BLUE = (77, 141, 255); TEAL = (45, 212, 191); RULE = (34, 44, 66)
FONT = "/System/Library/Fonts/HelveticaNeue.ttc"
bold = lambda s: ImageFont.truetype(FONT, s, index=1)

# background: navy with a soft glow from the top-left corner
img = Image.new("RGB", (W, H), BASE)
px = img.load()
for y in range(H):
    for x in range(W):
        d = math.hypot(x / 1.25, y) / 560
        if d < 1:
            t = (1 - d) ** 1.7
            px[x, y] = tuple(round(b + (g - b) * t) for b, g in zip(BASE, GLOW))
# grid: 60px pitch, white at alpha 12
grid = Image.new("RGBA", (W, H), (0, 0, 0, 0)); gd = ImageDraw.Draw(grid)
for x in range(0, W, 60): gd.line([(x, 0), (x, H)], fill=(255, 255, 255, 12))
for y in range(0, H, 60): gd.line([(0, y), (W, y)], fill=(255, 255, 255, 12))
img = Image.alpha_composite(img.convert("RGBA"), grid)

# wordmark, drawn from the font by gen/wordmark.py
WORDMARK_HEIGHT = 80
img.alpha_composite(draw_wordmark(WORDMARK_HEIGHT, INK), (97, 96))
d = ImageDraw.Draw(img)

# headline: segments per line; "ink" and "muted" are flat, "accent" takes the blue-to-teal gradient over its own span
LINES = [
    [("A complete platform to build", "ink")],
    [("and run focused AI agents", "ink")],
]
def line_width(font, segs): return sum(font.getlength(t) for t, _ in segs)
def draw_lines(img, x0, top, f, pitch, size):
    d = ImageDraw.Draw(img)
    for i, segs in enumerate(LINES):
        y = top + i * pitch; x = x0
        for t, kind in segs:
            w = f.getlength(t)
            if kind == "accent":
                mask = Image.new("L", img.size, 0); ImageDraw.Draw(mask).text((x, y), t, font=f, fill=255)
                grad = Image.new("RGBA", img.size, (0, 0, 0, 0)); gp = grad.load()
                for gx in range(int(x) - 2, int(x + w) + 3):
                    s = min(1, max(0, (gx - x) / w))
                    c = tuple(round(a + (b - a) * s) for a, b in zip(BLUE, TEAL)) + (255,)
                    for gy in range(int(y) - 10, int(y + size) + 40): gp[gx, gy] = c
                img.paste(grad, (0, 0), mask)
            else:
                d.text((x, y), t, font=f, fill=INK if kind == "ink" else MUTED)
            x += w
MAX_SIZE = 72
size = MAX_SIZE
while max(line_width(bold(size), l) for l in LINES) > 1006: size -= 1
f = bold(size); pitch = round(size * 1.3)
LONG_BLOCK_LIFT = 22  # a four-line heading is raised so it clears the rule above the address
n = len(LINES); top = round((300 + 462) / 2 - n * pitch / 2) + 6 - (LONG_BLOCK_LIFT if n > 3 else 0)
draw_lines(img, 97, top, f, pitch, size)

# rule and the address
d = ImageDraw.Draw(img)
d.line([(97, 530), (1103, 530)], fill=RULE, width=1)
d.text((97, 572), "tactet.com", font=bold(24), fill=INK, anchor="ls")
out = img.convert("RGB"); out.save(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "html", "images", OUT_NAME), optimize=True)
print("saved", out.size, "size", size, "widest line", round(max(line_width(f, l) for l in LINES)), "of 1006")
