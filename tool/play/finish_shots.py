"""Recorta las capturas del emulador al formato de Google Play.

Uso: python3 tool/play/finish_shots.py <carpeta con es/ en/ pt/>

Quita la barra de estado, la de gestos y el borde que dibuja el emulador, y
deja cada captura en 1080x2160 (proporción 2:1, el máximo que acepta Play)
en docs/play/screenshots/<idioma>/.
"""

import sys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
BOX = (5, 63, 1075, 63 + 2140)  # 1070x2140 dentro de 1080x2400

src = Path(sys.argv[1])
for lang in ("es", "en", "pt"):
    out = ROOT / "docs/play/screenshots" / lang
    out.mkdir(parents=True, exist_ok=True)
    for shot in sorted((src / lang).glob("0*.png")):
        image = Image.open(shot).convert("RGB").crop(BOX)
        image.resize((1080, 2160), Image.LANCZOS).save(out / shot.name, optimize=True)
        print(out / shot.name)
