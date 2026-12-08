# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

Estudiantes universitarios que estudian algebra booleana y necesitan resolver ejercicios y comprender el procedimiento.

## Product Purpose

Reunir las herramientas de algebra booleana en una app clara y rapida. El primer objetivo es igualar las capacidades principales de BooleanTT; despues se decidiran mejoras adicionales.

## Positioning

Explicaciones paso a paso y una experiencia visual mas clara que convierta cada resultado en material de aprendizaje.

## Operating Context

Uso individual en telefono durante clases, estudio y resolucion de ejercicios.

## Capabilities and Constraints

- Flutter para Android. Interfaz en español, inglés y portugués (gen-l10n, archivos ARB en `lib/l10n`). Sigue el idioma del sistema o el que se elija en la app; el nombre del ícono también se traduce.
- Simplificador por leyes: cada paso nombra la ley (identidad, anulación, idempotencia, complemento, doble negación, De Morgan, absorción, simplificación, adyacencia, consenso, distributiva, XOR) y muestra el fragmento que cambia. Si las leyes locales no llegan a la forma mínima, el último paso usa implicantes primos y lo dice. El resultado se verifica contra la tabla de verdad.
- SOP y POS mínimas (Quine–McCluskey) con el método tabular explicado.
- Mapa de Karnaugh editable SOP/POS en orden Gray de 2 a 5 variables, con celdas 0/1/X.
- Tabla de verdad independiente de hasta 6 variables: hasta 4 salidas, comparación de equivalencia y tabla editable con Σm, ΠM y formas mínimas.
- Generador de circuitos común, solo NAND (NAND–NAND) y solo NOR (NOR–NOR), con costo en compuertas y entradas, zoom y simulación con interruptores.
- Simulador libre con interruptores, LED y compuertas NOT, AND, OR, XOR, NAND, NOR y XNOR (de 2 a 4 entradas). Se guarda automáticamente y puede abrir cualquier circuito generado.
- Sistemas numéricos: conversión entre binario, octal, decimal y hexadecimal con procedimiento (potencias y divisiones sucesivas), complemento a 2 en 8/16/32 bits y operaciones aritméticas y bit a bit.
- Historial local automático y sección Aprender con compuertas, leyes con ejemplos resolubles y notación aceptada.
- Notación de entrada: ¬ ! ~ ' para NOT; · * & . ∧ o yuxtaposición para AND; + | ∨ para OR; ⊕ ^ para XOR.
- Compartir resultados como texto o como imagen PNG desde la solución, el mapa de Karnaugh, el circuito, la tabla de verdad y el simulador; los valores de la calculadora de bases se comparten como texto.
- Monetización: anuncios de AdMob (banner adaptativo al pie de la pantalla de inicio, la solución, Karnaugh, circuito, tabla de verdad, sistemas numéricos y Aprender; intersticial solo al volver de un resultado, desde el tercero y con 3 minutos de separación). Formulario de consentimiento de Google (UMP) donde la ley lo exige. BoolLab Pro: pago único `pro_lifetime` en Google Play que quita los anuncios. El simulador nunca muestra anuncios.
- Pendiente frente al referente: enlaces directos para compartir (requieren un dominio propio) y operadores proposicionales → y ↔.
- Nombre: BoolLab (en Google Play, "BoolLab: Álgebra de Boole"); applicationId com.jovasoft.boollab. Ícono: compuerta NAND blanca sobre azul, generado con tool/make_icon.py. Política de privacidad: /politicas/boollab en my_apps_page (contempla AdMob y versión Pro).
- Las herramientas aun no implementadas deben presentarse honestamente como proximas funciones.

## Brand Commitments

Aplicar la identidad descrita en `DESING.md` y adaptarla a los patrones nativos de Material 3.

## Evidence on Hand

- `DESING.md`: tokens y reglas visuales proporcionadas por el usuario.
- App de referencia: BooleanTT en Google Play.

## Product Principles

- Enseñar el procedimiento, no solo mostrar el resultado.
- Mantener las herramientas importantes a pocos toques.
- Priorizar legibilidad y jerarquia sobre decoracion.
- Igualar el alcance del referente antes de ampliar el producto.
