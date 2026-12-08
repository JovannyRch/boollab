"""Verifica los límites de Google Play en docs/PLAY_STORE.md.

Uso: python3 tool/check_listing.py
"""

import re
import sys
from pathlib import Path

LIMITS = {"title": 30, "short": 80, "long": 4000}
LANGS = ("es", "en", "pt")

text = (Path(__file__).resolve().parent.parent / "docs/PLAY_STORE.md").read_text()
failed = False
for lang in LANGS:
    for field, limit in LIMITS.items():
        tag = f"listing:{lang}:{field}"
        match = re.search(rf"<!-- {tag} -->\n(.*?)\n<!-- /{tag} -->", text, re.S)
        if not match:
            print(f"FALTA  {tag}")
            failed = True
            continue
        value = match.group(1).strip()
        ok = len(value) <= limit
        failed |= not ok
        print(f"{'OK   ' if ok else 'LARGO'}  {tag:<20} {len(value):>4}/{limit}")
sys.exit(1 if failed else 0)
