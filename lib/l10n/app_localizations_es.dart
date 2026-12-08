// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Resuelve lógica sin\nsaltarte los pasos.';

  @override
  String get homeIntro =>
      'Escribe una expresión y conviértela en una explicación que sí puedas estudiar.';

  @override
  String get expressionLabel => 'Expresión booleana';

  @override
  String get opNegation => 'Negación';

  @override
  String get opOpenParen => 'Abrir paréntesis';

  @override
  String get opCloseParen => 'Cerrar paréntesis';

  @override
  String get solveStepByStep => 'Resolver paso a paso';

  @override
  String get recent => 'Recientes';

  @override
  String get tools => 'Herramientas';

  @override
  String get toolsIntro =>
      'Todo lo que necesitas para practicar y comprobar tus ejercicios.';

  @override
  String get toolSimplify => 'Simplificar expresiones';

  @override
  String get toolSimplifyDesc => 'Leyes paso a paso, SOP y POS mínimas';

  @override
  String get toolKarnaugh => 'Mapa de Karnaugh';

  @override
  String get toolKarnaughDesc => 'Agrupa y minimiza de 2 a 5 variables';

  @override
  String get toolTruthTable => 'Tabla de verdad';

  @override
  String get toolTruthTableDesc =>
      'Varias salidas, equivalencias y tabla editable';

  @override
  String get toolCircuits => 'Circuitos lógicos';

  @override
  String get toolCircuitsDesc => 'Común, solo NAND o solo NOR, con simulación';

  @override
  String get toolSimulator => 'Simulador de circuitos';

  @override
  String get toolSimulatorDesc =>
      'Arma tu circuito con interruptores, compuertas y LEDs';

  @override
  String get toolNumbers => 'Sistemas numéricos';

  @override
  String get toolNumbersDesc =>
      'Binario, octal, decimal, hexadecimal y operaciones';

  @override
  String get toolLearn => 'Aprender';

  @override
  String get toolLearnDesc => 'Compuertas, leyes y notación';

  @override
  String get history => 'Historial';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get emptyMapTitle => 'Crear mapa vacío';

  @override
  String get emptyMapBody => 'Elige cuántas variables tendrá la función.';

  @override
  String variablesCount(Object count) {
    return '$count variables';
  }

  @override
  String get errorEmptyExpression => 'Escribe una expresión.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Admite hasta $limit variables.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Símbolo inesperado: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Símbolo no válido: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Falta cerrar un paréntesis.';

  @override
  String get errorIncompleteExpression => 'La expresión está incompleta.';

  @override
  String get errorMapVariables =>
      'El mapa de Karnaugh requiere entre 2 y 5 variables.';

  @override
  String get errorInvalidTerms =>
      'Los minterms deben ser válidos y no repetirse.';

  @override
  String get errorEmptyNumber => 'Escribe un número.';

  @override
  String errorInvalidDigit(Object digit) {
    return '“$digit” no es un dígito válido en esta base.';
  }

  @override
  String get errorBitwiseNegative =>
      'Las operaciones bit a bit usan números no negativos.';

  @override
  String get errorDivisionByZero => 'No se puede dividir entre cero.';

  @override
  String get errorShiftTooLarge => 'Desplazamiento demasiado grande.';

  @override
  String get errorAtLeastOneExpression => 'Escribe al menos una expresión.';

  @override
  String get solution => 'Solución';

  @override
  String get copyResult => 'Copiar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get yourExpression => 'Tu expresión';

  @override
  String get minimalSop => 'Suma de productos mínima (SOP)';

  @override
  String get minimalPos => 'Producto de sumas mínimo (POS)';

  @override
  String get viewCircuit => 'Ver circuito lógico';

  @override
  String get lawSimplification => 'Simplificación';

  @override
  String get lawsNone =>
      'La expresión ya no admite simplificación con las leyes del álgebra de Boole.';

  @override
  String get lawsIntro =>
      'Cada paso aplica una ley y muestra la parte que cambia.';

  @override
  String get tabularMethod => 'Método tabular (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Comprueba el resultado con la forma canónica y los grupos.';

  @override
  String get truthTable => 'Tabla de verdad';

  @override
  String verified(Object result, Object count) {
    return 'Comprobado: f = $result coincide con tu expresión en las $count combinaciones.';
  }

  @override
  String get stepOriginal => 'Expresión original';

  @override
  String get stepEvaluate => 'Evaluar combinaciones';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'La tabla prueba $count combinaciones y conserva las filas cuya salida es $value.';
  }

  @override
  String get stepCanonical => 'Construir la forma canónica';

  @override
  String stepGroup(Object index) {
    return 'Simplificar el grupo $index';
  }

  @override
  String get stepMinimal => 'Resultado mínimo';

  @override
  String get stepNoRedundant => 'No quedan grupos redundantes.';

  @override
  String stepPosGroup(Object term) {
    return 'El grupo elimina las variables que cambian y conserva $term.';
  }

  @override
  String get noteDistributive => 'Distributiva';

  @override
  String get noteComplement => 'Complemento';

  @override
  String get noteIdentity => 'Identidad';

  @override
  String noteEliminated(Object variables) {
    return '$variables cambian y se eliminan por complemento';
  }

  @override
  String get noteUnique => 'No admite otra combinación.';

  @override
  String get lawConstantNegation => 'Negación de constante';

  @override
  String get lawAnnulment => 'Anulación';

  @override
  String get lawIdentity => 'Identidad';

  @override
  String get lawXorConstant => 'XOR con constante';

  @override
  String get lawDoubleNegation => 'Doble negación';

  @override
  String get lawIdempotence => 'Idempotencia';

  @override
  String get lawXorSelf => 'XOR consigo mismo';

  @override
  String get lawComplement => 'Complemento';

  @override
  String get lawAbsorption => 'Absorción';

  @override
  String get lawAdjacency => 'Distributiva y complemento';

  @override
  String get lawConsensus => 'Consenso';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'Negación de XOR';

  @override
  String get lawXorDefinition => 'Definición de XOR';

  @override
  String get lawDistributive => 'Distributiva';

  @override
  String get lawMinimalCover =>
      'Cobertura mínima (consenso / implicantes primos)';

  @override
  String get lawCommutative => 'Conmutativa';

  @override
  String get lawAssociative => 'Asociativa';

  @override
  String get karnaughMap => 'Mapa de Karnaugh';

  @override
  String get sopOnes => 'SOP · unos';

  @override
  String get posZeros => 'POS · ceros';

  @override
  String get grayOrder => 'Orden Gray';

  @override
  String get kmapHint =>
      'Toca una celda para alternar 0, 1 y X (no importa). Los bordes opuestos también son vecinos.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Filas $rows · Columnas $columns';
  }

  @override
  String get kmapSwipe => 'Desliza para ver las 32 celdas';

  @override
  String get kmapWrapHint =>
      'El mismo color en bordes opuestos indica que el grupo continúa al otro lado.';

  @override
  String get kmapGroupsOnes => 'Grupos mínimos de unos';

  @override
  String get kmapGroupsZeros => 'Grupos mínimos de ceros';

  @override
  String kmapNoGroups(Object result) {
    return 'No se requieren grupos. La función simplificada es $result.';
  }

  @override
  String get result => 'Resultado';

  @override
  String kmapCellHint(Object value) {
    return 'Cambiar a $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minterm $minterm, $assignment, valor $value';
  }

  @override
  String get kmapDontCare => 'X, no importa';

  @override
  String kmapCellGroups(Object groups) {
    return 'grupos $groups';
  }

  @override
  String get logicCircuit => 'Circuito lógico';

  @override
  String get circuitCommon => 'Común';

  @override
  String get circuitNandOnly => 'Solo NAND';

  @override
  String get circuitNorOnly => 'Solo NOR';

  @override
  String get circuitSimplified => 'Simplificada';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Suma de productos mínima con AND, OR y NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Sigue la estructura de la expresión tal como la escribiste.';

  @override
  String get circuitNandDesc =>
      'Forma NAND–NAND: la suma de productos mínima con una sola clase de compuerta.';

  @override
  String get circuitNorDesc =>
      'Forma NOR–NOR: el producto de sumas mínimo con una sola clase de compuerta.';

  @override
  String get circuitZoomHint =>
      'Pellizca para hacer zoom. Toca una entrada para cambiar su valor.';

  @override
  String get statGates => 'Compuertas';

  @override
  String get statInputs => 'Entradas';

  @override
  String get statOutput => 'Salida';

  @override
  String get editInSimulator => 'Editar en el simulador';

  @override
  String get inputs => 'Entradas';

  @override
  String get tabExpressions => 'Expresiones';

  @override
  String get tabEditable => 'Tabla editable';

  @override
  String outputLabel(Object index) {
    return 'Salida f$index';
  }

  @override
  String get expression => 'Expresión';

  @override
  String get removeOutput => 'Quitar salida';

  @override
  String get addOutput => 'Agregar salida';

  @override
  String get calculate => 'Calcular';

  @override
  String outputsEquivalent(Object count) {
    return 'Las $count salidas son equivalentes: coinciden en todas las filas.';
  }

  @override
  String get outputsDiffer =>
      'Las salidas no son equivalentes. Las filas resaltadas son donde difieren.';

  @override
  String get minimalForms => 'Formas mínimas';

  @override
  String get variables => 'Variables';

  @override
  String get editableHint =>
      'Toca un valor de f para alternar entre 0, 1 y X (no importa).';

  @override
  String get allZero => 'Todo en 0';

  @override
  String get allOne => 'Todo en 1';

  @override
  String get sopMinimal => 'SOP mínima';

  @override
  String get posMinimal => 'POS mínima';

  @override
  String get kmapShort => 'Mapa K';

  @override
  String get circuit => 'Circuito';

  @override
  String get numberSystems => 'Sistemas numéricos';

  @override
  String get tabConvert => 'Convertir';

  @override
  String get tabOperate => 'Operar';

  @override
  String get baseBinary => 'Binario';

  @override
  String get baseOctal => 'Octal';

  @override
  String get baseDecimal => 'Decimal';

  @override
  String get baseHex => 'Hexadecimal';

  @override
  String numberIn(Object base) {
    return 'Número en $base';
  }

  @override
  String get procedure => 'Procedimiento';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → decimal (potencias de $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Decimal → $base (divisiones entre $radix)';
  }

  @override
  String get twosComplement => 'Complemento a 2';

  @override
  String bitsCount(Object count) {
    return '$count bits';
  }

  @override
  String twosNegative(Object value) {
    return 'Se invierten los bits de $value y se suma 1.';
  }

  @override
  String get twosPositive => 'Positivo: el bit de signo es 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'No cabe en $bits bits (rango $min a $max).';
  }

  @override
  String get firstNumber => 'Primer número';

  @override
  String get secondNumber => 'Segundo número';

  @override
  String get shiftPositions => 'Posiciones (decimal)';

  @override
  String remainderLine(Object value) {
    return 'Residuo: $value';
  }

  @override
  String get bitwise => 'Bit a bit';

  @override
  String copyValue(Object base) {
    return 'Copiar $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base copiado';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   residuo $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Residuos de abajo hacia arriba: $digits';
  }

  @override
  String get opAdd => 'Suma';

  @override
  String get opSubtract => 'Resta';

  @override
  String get opMultiply => 'Multiplicación';

  @override
  String get opDivide => 'División entera';

  @override
  String opBitwise(Object name) {
    return '$name bit a bit';
  }

  @override
  String get opShiftLeft => 'Desplazar a la izquierda';

  @override
  String get opShiftRight => 'Desplazar a la derecha';

  @override
  String get historyClearTitle => '¿Borrar todo el historial?';

  @override
  String get cannotUndo => 'Esta acción no se puede deshacer.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Borrar';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get historyEmpty =>
      'Aquí aparecerán las expresiones que resuelvas. Se guardan automáticamente en tu teléfono.';

  @override
  String get learn => 'Aprender';

  @override
  String get logicGates => 'Compuertas lógicas';

  @override
  String get gatesHint => 'Toca una compuerta para ver su tabla de verdad.';

  @override
  String get booleanLaws => 'Leyes del álgebra de Boole';

  @override
  String get lawsHint =>
      'Cada ley trae un ejemplo que puedes resolver paso a paso.';

  @override
  String get notation => 'Notación aceptada';

  @override
  String get tryIt => 'Probar';

  @override
  String get constants => 'Constantes';

  @override
  String get gateNotDesc =>
      'Invierte la entrada: 1 se vuelve 0 y 0 se vuelve 1.';

  @override
  String get gateAndDesc => 'Vale 1 solo si todas sus entradas valen 1.';

  @override
  String get gateOrDesc => 'Vale 1 si al menos una entrada vale 1.';

  @override
  String get gateXorDesc => 'Vale 1 cuando las entradas son distintas.';

  @override
  String get gateNandDesc =>
      'AND negada. Es universal: con ella se construye cualquier circuito.';

  @override
  String get gateNorDesc => 'OR negada. También es universal.';

  @override
  String get gateXnorDesc =>
      'XOR negada: vale 1 cuando las entradas son iguales.';

  @override
  String get simulator => 'Simulador';

  @override
  String get replaceBoardTitle => '¿Reemplazar el tablero?';

  @override
  String get replaceBoardBody =>
      'El simulador tiene un circuito guardado. Si cargas el nuevo, se perderá.';

  @override
  String get keep => 'Conservar';

  @override
  String get replace => 'Reemplazar';

  @override
  String get removeConnections => 'Quitar sus conexiones';

  @override
  String get deletePart => 'Eliminar pieza';

  @override
  String get clearBoardTitle => '¿Vaciar el tablero?';

  @override
  String get clearBoardBody => 'Se quitarán todas las piezas.';

  @override
  String get clear => 'Vaciar';

  @override
  String get partSwitch => 'Interruptor';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Constante';

  @override
  String partGate(Object name) {
    return 'Compuerta $name';
  }

  @override
  String get howToUse => 'Cómo usarlo';

  @override
  String get howToUseTitle => 'Cómo usar el simulador';

  @override
  String get howToUseBody =>
      '• Agrega piezas desde la barra inferior.\n• Arrastra una pieza para moverla.\n• Toca la salida de una pieza (derecha) y luego una entrada (izquierda) para conectarlas.\n• Toca una entrada conectada para soltar su cable.\n• Toca un interruptor para cambiar su valor.\n• Mantén presionada una pieza para cambiar sus entradas o eliminarla.\n• Pellizca para hacer zoom y arrastra el fondo para moverte.\n\nEl tablero se guarda automáticamente.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get clearBoard => 'Vaciar tablero';

  @override
  String get wireHint => 'Toca la entrada a la que quieres conectar el cable.';

  @override
  String get simulatorEmpty =>
      'Agrega interruptores, compuertas y un LED desde la barra inferior para empezar.';

  @override
  String addPart(Object name) {
    return 'Agregar $name';
  }

  @override
  String get share => 'Compartir';

  @override
  String get shareText => 'Compartir como texto';

  @override
  String get shareImage => 'Compartir como imagen';

  @override
  String get shareFooter => 'Resuelto con BoolLab';

  @override
  String get shareError => 'No se pudo compartir.';

  @override
  String get stepsHeading => 'Pasos';

  @override
  String get pro => 'BoolLab Pro';

  @override
  String get proTitle => 'Estudia sin anuncios';

  @override
  String get proSubtitle =>
      'Un solo pago y BoolLab queda sin anuncios para siempre.';

  @override
  String get proBenefitNoAds => 'Sin banners ni anuncios a pantalla completa';

  @override
  String get proBenefitOnce => 'Pago único, sin suscripción';

  @override
  String get proBenefitRestore =>
      'Se restaura al reinstalar con la misma cuenta de Google';

  @override
  String get proBenefitSupport => 'Apoyas el desarrollo de nuevas herramientas';

  @override
  String proBuy(String price) {
    return 'Comprar por $price';
  }

  @override
  String get proBuyNoPrice => 'Comprar BoolLab Pro';

  @override
  String get proRestore => 'Restaurar compra';

  @override
  String get proActive => 'Ya tienes BoolLab Pro';

  @override
  String get proActiveBody =>
      'Gracias por tu apoyo. No verás anuncios en la app.';

  @override
  String get proStoreUnavailable =>
      'Google Play no está disponible en este momento. Revisa tu conexión.';

  @override
  String get proPending => 'Procesando la compra…';

  @override
  String get proPurchased => '¡Gracias! Ya tienes BoolLab Pro.';

  @override
  String get proRestored => 'Compra restaurada.';

  @override
  String get proError => 'No se pudo completar la compra. Intenta de nuevo.';

  @override
  String get proNotFound =>
      'No encontramos una compra de BoolLab Pro en esta cuenta.';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get adPrivacy => 'Privacidad de anuncios';

  @override
  String get linkError => 'No se pudo abrir el enlace.';
}
