"""Genera el ícono de BoolLab: una compuerta NAND blanca sobre azul.

Uso: python3 tool/make_icon.py
Produce los íconos de Android (heredados, adaptativos y monocromo) y el
ícono de 512 px para Google Play en tool/icon/.
"""

from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "android/app/src/main/res"
OUT = ROOT / "tool/icon"

BLUE_TOP = (72, 140, 248)  # un poco más claro que #3b82f6
BLUE_BOTTOM = (37, 99, 235)  # #2563eb
WHITE = (255, 255, 255, 255)
SS = 4  # sobremuestreo para bordes suaves
SCALE = 0.86  # tamaño de la compuerta respecto al lienzo


def gate(size: int) -> Image.Image:
    """Compuerta en un lienzo de 108 unidades (el del ícono adaptativo).

    Todo queda dentro del círculo seguro de 66 unidades de diámetro.
    """
    big = size * SS
    u = big / 108
    img = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    stroke = 5 * u

    def line(x1, y1, x2, y2):
        d.rounded_rectangle(
            (x1 * u, y1 * u - stroke / 2, x2 * u, y1 * u + stroke / 2),
            radius=stroke / 2,
            fill=WHITE,
        )

    def body(top, bottom, left, mid, fill):
        """Cuerpo AND: lado recto a la izquierda y semicírculo a la derecha."""
        r = (bottom - top) / 2
        d.rounded_rectangle(
            (left * u, top * u, (mid + 0.5) * u, bottom * u),
            radius=3 * u,
            fill=fill,
            corners=(True, False, False, True),
        )
        d.pieslice(
            ((mid - r) * u, top * u, (mid + r) * u, bottom * u), -90, 90, fill=fill
        )

    def dot(cx, cy, r, fill):
        d.ellipse(((cx - r) * u, (cy - r) * u, (cx + r) * u, (cy + r) * u), fill=fill)

    clear = (0, 0, 0, 0)
    # Contorno: cuerpo blanco y, encima, el interior transparente.
    top, bottom, left, mid = 36, 72, 36, 50
    w = 5
    body(top, bottom, left, mid, WHITE)
    body(top + w, bottom - w, left + w, mid, clear)
    # Entradas y salida, con terminales redondas como en un esquema.
    line(26, 47, left + 1, 47)
    line(26, 61, left + 1, 61)
    dot(26, 47, 3, WHITE)
    dot(26, 61, 3, WHITE)
    # Burbuja de negación (NAND) y salida.
    cx, br = 72.5, 3.8
    dot(cx, 54, br + 2.4, WHITE)
    dot(cx, 54, br - 0.4, clear)
    line(cx + br + 1.5, 54, 84, 54)
    dot(84, 54, 3, WHITE)
    # Se reduce alrededor del centro para dejar margen dentro de la máscara.
    inner = round(big * SCALE)
    small = img.resize((inner, inner), Image.LANCZOS)
    framed = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    framed.alpha_composite(small, ((big - inner) // 2, (big - inner) // 2))
    return framed.resize((size, size), Image.LANCZOS)


def background(size: int) -> Image.Image:
    img = Image.new("RGBA", (size, size))
    d = ImageDraw.Draw(img)
    for y in range(size):
        t = y / max(1, size - 1)
        color = tuple(round(a + (b - a) * t) for a, b in zip(BLUE_TOP, BLUE_BOTTOM))
        d.line((0, y, size, y), fill=color + (255,))
    return img


def full_icon(size: int, rounded: bool) -> Image.Image:
    """Ícono completo: muestra la zona visible (72 de 108 unidades)."""
    canvas = size * 108 // 72
    fg = gate(canvas)
    offset = (canvas - size) // 2
    icon = background(size)
    icon.alpha_composite(fg.crop((offset, offset, offset + size, offset + size)))
    if not rounded:
        return icon
    mask = Image.new("L", (size * SS, size * SS), 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        (0, 0, size * SS - 1, size * SS - 1), radius=size * SS * 0.22, fill=255
    )
    icon.putalpha(mask.resize((size, size), Image.LANCZOS))
    return icon


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    densities = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
    for name, scale in densities.items():
        folder = RES / f"mipmap-{name}"
        folder.mkdir(exist_ok=True)
        full_icon(round(48 * scale), rounded=True).save(folder / "ic_launcher.png")
        gate(round(108 * scale)).save(folder / "ic_launcher_foreground.png")

    anydpi = RES / "mipmap-anydpi-v26"
    anydpi.mkdir(exist_ok=True)
    (anydpi / "ic_launcher.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        '    <background android:drawable="@drawable/ic_launcher_background" />\n'
        '    <foreground android:drawable="@mipmap/ic_launcher_foreground" />\n'
        '    <monochrome android:drawable="@mipmap/ic_launcher_foreground" />\n'
        "</adaptive-icon>\n"
    )
    (RES / "drawable/ic_launcher_background.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<shape xmlns:android="http://schemas.android.com/apk/res/android">\n'
        "    <gradient\n"
        '        android:angle="270"\n'
        '        android:startColor="#488CF8"\n'
        '        android:endColor="#2563EB" />\n'
        "</shape>\n"
    )

    full_icon(512, rounded=False).save(OUT / "play_store_512.png")
    full_icon(1024, rounded=True).save(OUT / "preview_1024.png")
    preview = Image.new("RGBA", (760, 200), (245, 245, 245, 255))
    x = 20
    for s in (192, 144, 96, 72, 48):
        preview.alpha_composite(full_icon(s, rounded=True), (x, (200 - s) // 2))
        x += s + 24
    preview.save(OUT / "preview_sizes.png")


if __name__ == "__main__":
    main()
