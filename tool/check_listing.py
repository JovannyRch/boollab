"""Verifica los límites de Google Play en la ficha de fastlane.

Uso: python3 tool/check_listing.py
Lee fastlane/metadata/android/<idioma>/ (título, descripciones y notas de la
versión de pubspec.yaml).
"""

import re
import sys
from pathlib import Path

root = Path(__file__).resolve().parent.parent
meta = root / "fastlane/metadata/android"
build = re.search(r"^version: .*\+(\d+)$", (root / "pubspec.yaml").read_text(), re.M).group(1)
LIMITS = {
    "title.txt": 30,
    "short_description.txt": 80,
    "full_description.txt": 4000,
    f"changelogs/{build}.txt": 500,
}

failed = False
for locale in sorted(p.name for p in meta.iterdir() if p.is_dir()):
    for name, limit in LIMITS.items():
        path = meta / locale / name
        if not path.exists():
            print(f"FALTA  {locale}/{name}")
            failed = True
            continue
        size = len(path.read_text().strip())
        ok = 0 < size <= limit
        failed |= not ok
        print(f"{'OK   ' if ok else 'MAL  '}  {locale + '/' + name:<40} {size:>4}/{limit}")
sys.exit(1 if failed else 0)
