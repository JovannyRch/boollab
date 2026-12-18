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

- Flutter para Android. Interfaz en 16 idiomas: español, inglés, portugués, francés, alemán, italiano, ruso, chino, japonés, coreano, hindi, hebreo (RTL), checo, eslovaco, danés y finlandés (gen-l10n, archivos ARB en `lib/l10n`; la lista del selector está en `LocaleController.names`). Sigue el idioma del sistema o el que se elija en la app. Fórmulas, tablas, mapas y números se muestran siempre de izquierda a derecha.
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
- Lanzamiento sin anuncios ni compras para ganar usuarios y reseñas. La integración de AdMob (con consentimiento UMP) y BoolLab Pro (`pro_lifetime`) está guardada en el commit 8a4287e; para recuperarla, revertir el commit que la quitó. La app guarda la fecha de primera apertura (`first_open`): al activar anuncios, quien instaló antes de la fecha de corte recibe Pro gratis (`Engagement.isFounder`). La calificación de Google Play se pide al volver del resultado 5, 25 y 80.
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
