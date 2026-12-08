"""Gráfico destacado de Google Play (1024x500) en es, en y pt.

Uso: python3 tool/play/make_feature_graphic.py
Necesita las capturas en docs/play/screenshots/<idioma>/ (finish_shots.py).
Fuente: Inter (SIL Open Font License 1.1), en tool/play/fonts/.
"""

import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tool"))
from make_icon import background, gate  # noqa: E402

FONTS = Path(__file__).resolve().parent / "fonts"
W, H = 1024, 500
TAGLINES = {
    "es": "Álgebra de Boole\npaso a paso",
    "en": "Boolean algebra,\nstep by step",
    "pt": "Álgebra booleana\npasso a passo",
}
DETAILS = {
    "es": "Leyes · Karnaugh · Circuitos",
    "en": "Laws · Karnaugh · Circuits",
    "pt": "Leis · Karnaugh · Circuitos",
}


def font(name: str, size: int) -> ImageFont.FreeTypeFont:
    return ImageFont.truetype(str(FONTS / name), size)


def rounded(image: Image.Image, radius: int) -> Image.Image:
    mask = Image.new("L", image.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        (0, 0, image.width - 1, image.height - 1), radius=radius, fill=255
    )
    image = image.convert("RGBA")
    image.putalpha(mask)
    return image


def app_tile(size: int) -> Image.Image:
    """Ícono en blanco con la compuerta azul, para que destaque sobre azul."""
    tile = Image.new("RGBA", (size, size), (255, 255, 255, 255))
    mark = gate(round(size * 108 / 72))
    offset = (mark.width - size) // 2
    mark = mark.crop((offset, offset, offset + size, offset + size))
    blue = Image.new("RGBA", mark.size, (37, 99, 235, 255))
    tile.paste(blue, (0, 0), mark)
    return rounded(tile, round(size * 0.22))


def graphic(lang: str) -> Image.Image:
    canvas = background(max(W, H)).crop((0, 0, W, H)).convert("RGBA")
    # Degradado diagonal suave: un velo más oscuro abajo a la derecha.
    veil = Image.new("L", (W, H))
    ImageDraw.Draw(veil).ellipse((420, 120, 1500, 900), fill=90)
    veil = veil.filter(ImageFilter.GaussianBlur(120))
    canvas.paste(Image.new("RGBA", (W, H), (20, 60, 180, 255)), (0, 0), veil)

    draw = ImageDraw.Draw(canvas)
    canvas.alpha_composite(app_tile(84), (64, 84))
    draw.text((166, 96), "BoolLab", font=font("Inter-SemiBold.otf", 52), fill="white")
    draw.multiline_text(
        (64, 214),
        TAGLINES[lang],
        font=font("Inter-SemiBold.otf", 46),
        fill="white",
        spacing=10,
    )
    draw.text(
        (66, 352),
        DETAILS[lang],
        font=font("Inter-Regular.otf", 24),
        fill=(219, 234, 254),
    )

    # Pantalla de la solución, como un teléfono que sale por abajo.
    shot = Image.open(ROOT / f"docs/play/screenshots/{lang}/02_solucion.png")
    phone_w = 300
    shot = shot.resize((phone_w, round(shot.height * phone_w / shot.width)))
    shot = shot.crop((0, 0, phone_w, 470))
    frame = Image.new("RGBA", (phone_w + 20, 500), (17, 17, 17, 255))
    frame = rounded(frame, 36)
    frame.alpha_composite(rounded(shot, 26), (10, 10))
    shadow = Image.new("RGBA", (frame.width + 80, frame.height + 80), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        (40, 40, 40 + frame.width, 40 + frame.height), radius=36, fill=(0, 0, 0, 90)
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(18))
    x, y = 640, 56
    canvas.alpha_composite(shadow, (x - 40, y - 28))
    canvas.alpha_composite(frame, (x, y))
    return canvas.convert("RGB")


def main() -> None:
    out = ROOT / "docs/play"
    for lang in TAGLINES:
        path = out / f"feature_graphic_{lang}.png"
        graphic(lang).save(path, optimize=True)
        print(path)


if __name__ == "__main__":
    main()
