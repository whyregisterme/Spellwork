"""Spellwork's card icon for Magelight's mod list (magelight/Spellwork/icon.png, 256x256 PNG).

    python tools/gen_icon.py

A filled soul gem in the page's copper accent on its card colour, drawn with Pillow; no art is copied.
"""
import os
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(HERE, 'magelight', 'Spellwork', 'icon.png')
S = 4
N = 256 * S
CARD = (28, 26, 23, 255)
EDGE = (74, 66, 54, 255)
ACCENT = (185, 139, 110, 255)
LIGHT = (222, 188, 160, 255)
DARK = (120, 84, 64, 255)
SOUL = (246, 238, 222, 255)


def p(x, y):
    return (x * S, y * S)


im = Image.new('RGBA', (N, N), (0, 0, 0, 0))
d = ImageDraw.Draw(im)
d.rounded_rectangle([4 * S, 4 * S, N - 4 * S, N - 4 * S], radius=28 * S, fill=CARD, outline=EDGE, width=3 * S)

glow = Image.new('RGBA', (N, N), (0, 0, 0, 0))
ImageDraw.Draw(glow).ellipse([p(74, 70)[0], p(74, 70)[1], p(182, 186)[0], p(182, 186)[1]], fill=(222, 188, 160, 90))
glow = glow.filter(ImageFilter.GaussianBlur(18 * S))
im.alpha_composite(glow)
d = ImageDraw.Draw(im)

# A cut gem: crown on top, pavilion below, facets in three tones.
top, girdle, bottom = 52, 104, 212
left, right, cx = 60, 196, 128
d.polygon([p(92, top), p(164, top), p(right, girdle), p(left, girdle)], fill=LIGHT)          # crown
d.polygon([p(left, girdle), p(right, girdle), p(cx, bottom)], fill=ACCENT)                  # pavilion
d.polygon([p(cx, girdle), p(right, girdle), p(cx, bottom)], fill=DARK)                      # shaded half
d.polygon([p(110, top), p(146, top), p(158, girdle), p(98, girdle)], fill=(236, 210, 186, 255))  # table
for a, b in [((92, top), (98, girdle)), ((164, top), (158, girdle)), ((98, girdle), (cx, bottom)),
             ((158, girdle), (cx, bottom)), ((left, girdle), (right, girdle))]:
    d.line([p(*a), p(*b)], fill=CARD, width=2 * S)
# The soul inside: a bright wisp at the heart.
wisp = Image.new('RGBA', (N, N), (0, 0, 0, 0))
ImageDraw.Draw(wisp).ellipse([p(112, 106)[0], p(112, 106)[1], p(144, 146)[0], p(144, 146)[1]], fill=SOUL)
wisp = wisp.filter(ImageFilter.GaussianBlur(5 * S))
im.alpha_composite(wisp)

im = im.resize((256, 256), Image.LANCZOS)
im.save(OUT, optimize=True)
print(OUT, os.path.getsize(OUT), 'bytes')
