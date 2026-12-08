"""Captura las pantallas de la ficha de Play en un idioma.

Uso (desde tool/play, con el emulador abierto y la app instalada):
    python3 run_shots.py es|en|pt
Borra los datos de la app, fija su idioma y deja las capturas en shots/<idioma>/.
"""
import sys
from ui import *
L = {
 'es': dict(loc='es-419', neg='Negación', op='Abrir paréntesis', cp='Cerrar paréntesis', solve='Resolver paso a paso',
            circuit='Ver circuito lógico', nand='Solo NAND', kmap='Mapa de Karnaugh\n', tt='Tabla de verdad\n',
            add='Agregar salida', calc='Calcular', nums='Sistemas numéricos\n'),
 'en': dict(loc='en-US', neg='Negation', op='Open parenthesis', cp='Close parenthesis', solve='Solve step by step',
            circuit='View logic circuit', nand='NAND only', kmap='Karnaugh map\n', tt='Truth table\n',
            add='Add output', calc='Calculate', nums='Number systems\n'),
 'pt': dict(loc='pt-BR', neg='Negação', op='Abrir parêntese', cp='Fechar parêntese', solve='Resolver passo a passo',
            circuit='Ver circuito lógico', nand='Só NAND', kmap='Mapa de Karnaugh\n', tt='Tabela-verdade\n',
            add='Adicionar saída', calc='Calcular', nums='Sistemas numéricos\n'),
}
lang = sys.argv[1]; t = L[lang]
ops = {'¬': t['neg'], '·': 'AND', '+': 'OR', '(': t['op'], ')': t['cp']}
out = f'shots/{lang}'
import os; os.makedirs(out, exist_ok=True)
PKG = 'com.jovasoft.boollab'
sh('shell', 'pm', 'clear', PKG)
sh('shell', 'cmd', 'locale', 'set-app-locales', PKG, '--locales', t['loc'])
sh('shell', 'monkey', '-p', PKG, '-c', 'android.intent.category.LAUNCHER', '1'); time.sleep(4)

type_expr('A·¬B+A·B+¬A·B·C', ops)
hide_keyboard()
shot(f'{out}/01_inicio.png')
tap(t['solve'], exact=True, wait=2.5)
hide_keyboard()
shot(f'{out}/02_solucion.png')
tap(t['circuit'], exact=True, wait=2)
tap(t['nand'], exact=True, wait=1.5)
tap('B = 0', exact=True); tap('C = 0', exact=True, wait=1.5)
hide_keyboard()
shot(f'{out}/04_circuito.png')
back(1.2); back(1.5)

type_expr('¬B·¬D+A·B+C·D', ops)
tap_scroll(t['kmap'])
hide_keyboard()
shot(f'{out}/03_karnaugh.png')
back(1.5)
tap_scroll(t['tt'])
tap(t['add'], exact=True, wait=1.2)
fields = [(x, y) for l, x, y, c in nodes() if c.endswith('EditText')]
tapxy(*fields[-1], 0.8)
sh('shell', 'input', 'text', 'AB+CD+!B!D'); time.sleep(0.5)
back(0.8)
tap(t['calc'], exact=True, wait=1.5)
hide_keyboard()
shot(f'{out}/05_tabla.png')
back(1.5)
tap_scroll(t['nums'])
fields = [(x, y) for l, x, y, c in nodes() if c.endswith('EditText')]
tapxy(*fields[0], 0.8); clear_field(20)
sh('shell', 'input', 'text', '2026'); time.sleep(0.6)
back(0.8)
hide_keyboard()
shot(f'{out}/06_numeros.png')
back(1.2)
print('listo', lang)
