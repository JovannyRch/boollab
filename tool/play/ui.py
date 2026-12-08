"""Ayuda para manejar la app en el emulador por texto de accesibilidad."""
import re, subprocess, sys, time, xml.etree.ElementTree as ET
ADB = '/Users/jova/Library/Android/sdk/platform-tools/adb'
def sh(*a): return subprocess.run([ADB, *a], capture_output=True, text=True).stdout
def nodes():
    sh('shell', 'uiautomator', 'dump', '/sdcard/ui.xml')
    root = ET.fromstring(sh('shell', 'cat', '/sdcard/ui.xml'))
    out = []
    for n in root.iter('node'):
        label = (n.get('content-desc') or n.get('text') or '').strip()
        x1, y1, x2, y2 = map(int, re.findall(r'\d+', n.get('bounds')))
        out.append((label, (x1 + x2) // 2, (y1 + y2) // 2, n.get('class')))
    return out
def find(pattern, exact=False):
    for label, x, y, cls in nodes():
        if (label == pattern) if exact else (pattern in label):
            return x, y
    return None
def tap(pattern, exact=False, wait=1.2):
    pos = find(pattern, exact)
    if not pos: raise SystemExit(f'No encontré: {pattern!r}')
    sh('shell', 'input', 'tap', str(pos[0]), str(pos[1])); time.sleep(wait)
def tapxy(x, y, wait=1.0): sh('shell', 'input', 'tap', str(x), str(y)); time.sleep(wait)
def scroll(dy=-900, x=540, y=1600):
    sh('shell', 'input', 'swipe', str(x), str(y), str(x), str(y + dy), '400'); time.sleep(1)
def back(wait=1.0): sh('shell', 'input', 'keyevent', 'BACK'); time.sleep(wait)
def shot(path):
    with open(path, 'wb') as f:
        f.write(subprocess.run([ADB, 'exec-out', 'screencap', '-p'], capture_output=True).stdout)
def labels():
    for l, x, y, c in nodes():
        if l: print(f'{x:5} {y:5} {c.split(".")[-1]:<14} {l[:80]!r}')
if __name__ == '__main__':
    labels()

OPS = {'¬': 'Negación', '·': 'AND', '+': 'OR', '^': 'XOR', '(': 'Abrir paréntesis', ')': 'Cerrar paréntesis'}
OPS_EN = {'¬': 'Negation', '·': 'AND', '+': 'OR', '^': 'XOR', '(': 'Open parenthesis', ')': 'Close parenthesis'}
def clear_field(n=40):
    sh('shell', 'input', 'keyevent', *(['KEYCODE_MOVE_END'] + ['KEYCODE_DEL'] * n))
def write_expr(expr, ops):
    """Letras con input text; operadores con los botones de la app."""
    pos = {}
    for sym, label in ops.items():
        pos[sym] = find(label, exact=True)
    for ch in expr:
        if ch in ops:
            sh('shell', 'input', 'tap', str(pos[ch][0]), str(pos[ch][1]))
        elif ch != ' ':
            sh('shell', 'input', 'text', ch)
        time.sleep(0.25)

def type_expr(expr, ops, field=(540, 880)):
    """Escribe en el campo principal; cierra el teclado flotante del
    emulador para tocar los operadores (la barra tapa el botón ¬)."""
    tapxy(950, field[1], 0.6); clear_field(); time.sleep(0.3)
    back(0.6)
    pos = {sym: find(label, exact=True) for sym, label in ops.items()}
    focused = False
    for ch in expr:
        if ch in ops:
            if focused:
                back(0.5); focused = False
            sh('shell', 'input', 'tap', str(pos[ch][0]), str(pos[ch][1])); time.sleep(0.3)
        elif ch != ' ':
            if not focused:
                tapxy(950, field[1], 0.6); focused = True
                sh('shell', 'input', 'keyevent', 'KEYCODE_MOVE_END')
            sh('shell', 'input', 'text', ch); time.sleep(0.3)
    if focused: back(0.6)

def tap_scroll(pattern, wait=2.5, tries=5):
    for _ in range(tries):
        if find(pattern):
            return tap(pattern, wait=wait)
        scroll(-500)
    raise SystemExit(f'No encontré: {pattern!r}')

def keyboard_shown():
    out = sh('shell', 'dumpsys', 'input_method')
    return 'mInputShown=true' in out or 'isInputViewShown=true' in out

def hide_keyboard():
    if keyboard_shown(): back(0.8)

_tap_scroll_old = tap_scroll
def tap_scroll(pattern, wait=2.5, tries=5):
    hide_keyboard()
    return _tap_scroll_old(pattern, wait, tries)
