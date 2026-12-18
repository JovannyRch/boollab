# Ficha de Google Play

Nombre confirmado por el dueño: "BoolLab". ID: `com.jovasoft.boollab`.
Primera versión sin anuncios ni compras (estrategia en `PRODUCT.md`).

Reglas que sigue este texto:

- Solo afirmaciones que la app cumple hoy. Nada de "la mejor", "la más
  completa" ni reseñas inventadas.
- No se nombra ni compara con otras apps.
- Sin emojis en el título; en la descripción, secciones en mayúsculas como en
  la ficha de Brevete Perú.
- Límites de Play: título 30, descripción corta 80, descripción larga 4000
  caracteres y notas 500. `python3 tool/check_listing.py` los verifica.

Idioma predeterminado de la ficha: español de Latinoamérica (es-419).

## Textos (fastlane)

Los textos viven en `fastlane/metadata/android/<idioma>/`: `title.txt`,
`short_description.txt`, `full_description.txt` y `changelogs/<versionCode>.txt`.
Son 20 fichas de Play en 16 idiomas; es-ES, en-IN, pt-PT y fr-CA son copias
de es-419, en-US, pt-BR y fr-FR. La app y la ficha hablan los mismos 16 idiomas.

```bash
python3 tool/check_listing.py      # límites de Play en las 20 fichas
cd fastlane && fastlane pull_listing   # lo publicado, en fastlane/play_current/
cd fastlane && fastlane listing        # sube los textos
```

La clave de la cuenta de servicio vive fuera del repo
(`~/.config/play/tablas.json`, ver `fastlane/Appfile`).

## Recursos gráficos

El ícono (512x512) es `tool/icon/play_store_512.png` y se regenera con
`python3 tool/make_icon.py`.

Las 8 capturas (1080x1920) y el gráfico destacado (1024x500) de cada idioma
salen de la app real: `tool/store_screenshots/capture_test.dart` dibuja las
pantallas con `flutter test` (sin emulador) y `compose.mjs` las enmarca con
Chrome en modo headless, con el título de `copy.json`. Quedan en
`fastlane/metadata/android/<idioma>/images/`, que git ignora porque se
regeneran.

| Toma | Pantalla |
|---|---|
| 1_solution | solución paso a paso con leyes, SOP, POS y comprobación |
| 2_karnaugh | mapa de Karnaugh de 4 variables con grupos |
| 3_circuit | circuito solo NAND con la salida encendida |
| 4_simulator | simulador con A⊕B⊕C y los interruptores encendidos |
| 5_truth_table | dos salidas equivalentes en la tabla de verdad |
| 6_numbers | 2025 en las cuatro bases con el procedimiento |
| 7_home | inicio con una expresión y las herramientas |
| 8_learn | compuertas lógicas de la sección Aprender |

```bash
tool/store_screenshots/build.sh          # las 20 fichas (o: build.sh es-419,en-US)
cd fastlane && fastlane screenshots      # sube solo las imágenes que cambiaron
```

## Categoría y etiquetas

- Categoría: Educación.
- Etiquetas sugeridas: Matemáticas, Herramientas de estudio.
- Contiene anuncios: no. Compras en la app: no.
- Público objetivo: 13 años o más (bachillerato y universidad). No dirigida a
  niños.
- Clasificación de contenido: herramienta educativa sin contenido sensible,
  sin interacción entre usuarios ni compras.

## Seguridad de los datos (borrador para Play Console)

Sale de la política de privacidad y del código. Revisar antes de enviar.

- ¿Recopila o comparte datos? **No.** El APK de release no pide permiso de
  internet ni del ID de publicidad.
- Historial, circuito del simulador, idioma, fecha de primera apertura y
  conteo de resultados se guardan solo en el teléfono: no cuentan como datos
  recopilados.
- Compartir resultados lo inicia el usuario con el menú de Android hacia la
  app que elige: no es una transmisión de la app.
- La ventana de calificación es de Google Play; la app no recibe la reseña.
- Eliminación de datos: no hay datos en servidores; el usuario borra el
  historial en la app o los datos de la app.

## Enlaces

- Política de privacidad: https://jovasoft.vercel.app/politicas/boollab
- Sitio web: no hay.
- Correo de contacto: jovannyrch@gmail.com
