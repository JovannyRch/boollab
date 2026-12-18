// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Решай логику,\nне пропуская шаги.';

  @override
  String get homeIntro =>
      'Введи выражение и получи объяснение, по которому действительно можно учиться.';

  @override
  String get expressionLabel => 'Булево выражение';

  @override
  String get opNegation => 'Отрицание';

  @override
  String get opOpenParen => 'Открыть скобку';

  @override
  String get opCloseParen => 'Закрыть скобку';

  @override
  String get solveStepByStep => 'Решить по шагам';

  @override
  String get recent => 'Недавние';

  @override
  String get tools => 'Инструменты';

  @override
  String get toolsIntro =>
      'Всё, что нужно, чтобы практиковаться и проверять задания.';

  @override
  String get toolSimplify => 'Упрощение выражений';

  @override
  String get toolSimplifyDesc => 'Законы по шагам, минимальные SOP и POS';

  @override
  String get toolKarnaugh => 'Карта Карно';

  @override
  String get toolKarnaughDesc =>
      'Группировка и минимизация от 2 до 5 переменных';

  @override
  String get toolTruthTable => 'Таблица истинности';

  @override
  String get toolTruthTableDesc =>
      'Несколько выходов, эквивалентность и редактируемая таблица';

  @override
  String get toolCircuits => 'Логические схемы';

  @override
  String get toolCircuitsDesc =>
      'Обычная, только NAND или только NOR, с симуляцией';

  @override
  String get toolSimulator => 'Симулятор схем';

  @override
  String get toolSimulatorDesc =>
      'Собери схему из переключателей, элементов и светодиодов';

  @override
  String get toolNumbers => 'Системы счисления';

  @override
  String get toolNumbersDesc =>
      'Двоичная, восьмеричная, десятичная, шестнадцатеричная и операции';

  @override
  String get toolLearn => 'Теория';

  @override
  String get toolLearnDesc => 'Логические элементы, законы и нотация';

  @override
  String get history => 'История';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Язык системы';

  @override
  String get emptyMapTitle => 'Пустая карта';

  @override
  String get emptyMapBody => 'Выбери, сколько переменных будет у функции.';

  @override
  String variablesCount(Object count) {
    return 'Переменных: $count';
  }

  @override
  String get errorEmptyExpression => 'Введи выражение.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Поддерживается не более $limit переменных.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Неожиданный символ: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Недопустимый символ: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Не закрыта скобка.';

  @override
  String get errorIncompleteExpression => 'Выражение не завершено.';

  @override
  String get errorMapVariables => 'Для карты Карно нужно от 2 до 5 переменных.';

  @override
  String get errorInvalidTerms =>
      'Минтермы должны быть допустимыми и не повторяться.';

  @override
  String get errorEmptyNumber => 'Введи число.';

  @override
  String errorInvalidDigit(Object digit) {
    return '«$digit» — недопустимая цифра в этой системе.';
  }

  @override
  String get errorBitwiseNegative =>
      'Побитовые операции работают с неотрицательными числами.';

  @override
  String get errorDivisionByZero => 'Делить на ноль нельзя.';

  @override
  String get errorShiftTooLarge => 'Слишком большой сдвиг.';

  @override
  String get errorAtLeastOneExpression => 'Введи хотя бы одно выражение.';

  @override
  String get solution => 'Решение';

  @override
  String get copyResult => 'Копировать результат';

  @override
  String get resultCopied => 'Результат скопирован';

  @override
  String get yourExpression => 'Твоё выражение';

  @override
  String get minimalSop => 'Минимальная сумма произведений (SOP)';

  @override
  String get minimalPos => 'Минимальное произведение сумм (POS)';

  @override
  String get viewCircuit => 'Показать логическую схему';

  @override
  String get lawSimplification => 'Упрощение';

  @override
  String get lawsNone =>
      'Выражение больше нельзя упростить законами булевой алгебры.';

  @override
  String get lawsIntro =>
      'Каждый шаг применяет один закон и показывает изменяемую часть.';

  @override
  String get tabularMethod => 'Табличный метод (Куайна–Мак-Класки)';

  @override
  String get tabularIntro =>
      'Проверка результата по канонической форме и группам.';

  @override
  String get truthTable => 'Таблица истинности';

  @override
  String verified(Object result, Object count) {
    return 'Проверено: f = $result совпадает с твоим выражением во всех комбинациях ($count).';
  }

  @override
  String get stepOriginal => 'Исходное выражение';

  @override
  String get stepEvaluate => 'Перебор комбинаций';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'Таблица перебирает все комбинации ($count) и оставляет строки, где выход равен $value.';
  }

  @override
  String get stepCanonical => 'Построение канонической формы';

  @override
  String stepGroup(Object index) {
    return 'Упрощение группы $index';
  }

  @override
  String get stepMinimal => 'Минимальный результат';

  @override
  String get stepNoRedundant => 'Избыточных групп не осталось.';

  @override
  String stepPosGroup(Object term) {
    return 'Группа исключает изменяющиеся переменные и сохраняет $term.';
  }

  @override
  String get noteDistributive => 'Дистрибутивность';

  @override
  String get noteComplement => 'Дополнение';

  @override
  String get noteIdentity => 'Тождество';

  @override
  String noteEliminated(Object variables) {
    return '$variables меняются и сокращаются по закону дополнения';
  }

  @override
  String get noteUnique => 'Другая комбинация невозможна.';

  @override
  String get lawConstantNegation => 'Отрицание константы';

  @override
  String get lawAnnulment => 'Аннулирование';

  @override
  String get lawIdentity => 'Тождество';

  @override
  String get lawXorConstant => 'XOR с константой';

  @override
  String get lawDoubleNegation => 'Двойное отрицание';

  @override
  String get lawIdempotence => 'Идемпотентность';

  @override
  String get lawXorSelf => 'XOR с самим собой';

  @override
  String get lawComplement => 'Дополнение';

  @override
  String get lawAbsorption => 'Поглощение';

  @override
  String get lawAdjacency => 'Дистрибутивность и дополнение';

  @override
  String get lawConsensus => 'Консенсус';

  @override
  String get lawDeMorgan => 'Де Морган';

  @override
  String get lawXorNegation => 'Отрицание XOR';

  @override
  String get lawXorDefinition => 'Определение XOR';

  @override
  String get lawDistributive => 'Дистрибутивность';

  @override
  String get lawMinimalCover =>
      'Минимальное покрытие (консенсус / простые импликанты)';

  @override
  String get lawCommutative => 'Коммутативность';

  @override
  String get lawAssociative => 'Ассоциативность';

  @override
  String get karnaughMap => 'Карта Карно';

  @override
  String get sopOnes => 'SOP · единицы';

  @override
  String get posZeros => 'POS · нули';

  @override
  String get grayOrder => 'Код Грея';

  @override
  String get kmapHint =>
      'Нажми на ячейку, чтобы переключать 0, 1 и X (безразлично). Противоположные края тоже соседние.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Строки $rows · Столбцы $columns';
  }

  @override
  String get kmapSwipe => 'Листай, чтобы увидеть все 32 ячейки';

  @override
  String get kmapWrapHint =>
      'Одинаковый цвет на противоположных краях означает, что группа продолжается с другой стороны.';

  @override
  String get kmapGroupsOnes => 'Минимальные группы единиц';

  @override
  String get kmapGroupsZeros => 'Минимальные группы нулей';

  @override
  String kmapNoGroups(Object result) {
    return 'Группы не нужны. Упрощённая функция: $result.';
  }

  @override
  String get result => 'Результат';

  @override
  String kmapCellHint(Object value) {
    return 'Изменить на $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Минтерм $minterm, $assignment, значение $value';
  }

  @override
  String get kmapDontCare => 'X, безразлично';

  @override
  String kmapCellGroups(Object groups) {
    return 'группы $groups';
  }

  @override
  String get logicCircuit => 'Логическая схема';

  @override
  String get circuitCommon => 'Обычная';

  @override
  String get circuitNandOnly => 'Только NAND';

  @override
  String get circuitNorOnly => 'Только NOR';

  @override
  String get circuitSimplified => 'Упрощённая';

  @override
  String get circuitOriginal => 'Исходная';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Минимальная сумма произведений на AND, OR и NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Повторяет структуру выражения в том виде, в каком оно записано.';

  @override
  String get circuitNandDesc =>
      'Форма NAND–NAND: минимальная сумма произведений на элементах одного типа.';

  @override
  String get circuitNorDesc =>
      'Форма NOR–NOR: минимальное произведение сумм на элементах одного типа.';

  @override
  String get circuitZoomHint =>
      'Масштабируй щипком. Нажми на вход, чтобы изменить его значение.';

  @override
  String get statGates => 'Элементы';

  @override
  String get statInputs => 'Входы';

  @override
  String get statOutput => 'Выход';

  @override
  String get editInSimulator => 'Открыть в симуляторе';

  @override
  String get inputs => 'Входы';

  @override
  String get tabExpressions => 'Выражения';

  @override
  String get tabEditable => 'Редактируемая таблица';

  @override
  String outputLabel(Object index) {
    return 'Выход f$index';
  }

  @override
  String get expression => 'Выражение';

  @override
  String get removeOutput => 'Удалить выход';

  @override
  String get addOutput => 'Добавить выход';

  @override
  String get calculate => 'Вычислить';

  @override
  String outputsEquivalent(Object count) {
    return 'Все выходы ($count) эквивалентны: совпадают во всех строках.';
  }

  @override
  String get outputsDiffer =>
      'Выходы не эквивалентны. Выделены строки, где они различаются.';

  @override
  String get minimalForms => 'Минимальные формы';

  @override
  String get variables => 'Переменные';

  @override
  String get editableHint =>
      'Нажми на значение f, чтобы переключать 0, 1 и X (безразлично).';

  @override
  String get allZero => 'Все 0';

  @override
  String get allOne => 'Все 1';

  @override
  String get sopMinimal => 'Минимальная SOP';

  @override
  String get posMinimal => 'Минимальная POS';

  @override
  String get kmapShort => 'Карта К';

  @override
  String get circuit => 'Схема';

  @override
  String get numberSystems => 'Системы счисления';

  @override
  String get tabConvert => 'Перевод';

  @override
  String get tabOperate => 'Операции';

  @override
  String get baseBinary => 'Двоичная';

  @override
  String get baseOctal => 'Восьмеричная';

  @override
  String get baseDecimal => 'Десятичная';

  @override
  String get baseHex => 'Шестнадцатеричная';

  @override
  String numberIn(Object base) {
    return 'Число ($base система)';
  }

  @override
  String get procedure => 'Ход решения';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → десятичная (степени $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Десятичная → $base (деление на $radix)';
  }

  @override
  String get twosComplement => 'Дополнительный код';

  @override
  String bitsCount(Object count) {
    return '$count бит';
  }

  @override
  String twosNegative(Object value) {
    return 'Инвертируем биты числа $value и прибавляем 1.';
  }

  @override
  String get twosPositive => 'Положительное: знаковый бит равен 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Не помещается в $bits бит (диапазон от $min до $max).';
  }

  @override
  String get firstNumber => 'Первое число';

  @override
  String get secondNumber => 'Второе число';

  @override
  String get shiftPositions => 'Позиции (десятичн.)';

  @override
  String remainderLine(Object value) {
    return 'Остаток: $value';
  }

  @override
  String get bitwise => 'Побитово';

  @override
  String copyValue(Object base) {
    return 'Копировать: $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base: скопировано';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   остаток $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Остатки снизу вверх: $digits';
  }

  @override
  String get opAdd => 'Сложение';

  @override
  String get opSubtract => 'Вычитание';

  @override
  String get opMultiply => 'Умножение';

  @override
  String get opDivide => 'Целочисленное деление';

  @override
  String opBitwise(Object name) {
    return 'Побитовое $name';
  }

  @override
  String get opShiftLeft => 'Сдвиг влево';

  @override
  String get opShiftRight => 'Сдвиг вправо';

  @override
  String get historyClearTitle => 'Очистить всю историю?';

  @override
  String get cannotUndo => 'Это действие нельзя отменить.';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get clearAll => 'Очистить всё';

  @override
  String get historyEmpty =>
      'Здесь появятся решённые тобой выражения. Они автоматически сохраняются на телефоне.';

  @override
  String get learn => 'Теория';

  @override
  String get logicGates => 'Логические элементы';

  @override
  String get gatesHint =>
      'Нажми на элемент, чтобы увидеть его таблицу истинности.';

  @override
  String get booleanLaws => 'Законы булевой алгебры';

  @override
  String get lawsHint =>
      'К каждому закону есть пример, который можно решить по шагам.';

  @override
  String get notation => 'Допустимая нотация';

  @override
  String get tryIt => 'Попробовать';

  @override
  String get constants => 'Константы';

  @override
  String get gateNotDesc => 'Инвертирует вход: 1 становится 0, а 0 — 1.';

  @override
  String get gateAndDesc => 'Даёт 1, только если все входы равны 1.';

  @override
  String get gateOrDesc => 'Даёт 1, если хотя бы один вход равен 1.';

  @override
  String get gateXorDesc => 'Даёт 1, когда входы различаются.';

  @override
  String get gateNandDesc =>
      'AND с отрицанием. Универсален: из него можно построить любую схему.';

  @override
  String get gateNorDesc => 'OR с отрицанием. Тоже универсален.';

  @override
  String get gateXnorDesc => 'XOR с отрицанием: даёт 1, когда входы равны.';

  @override
  String get simulator => 'Симулятор';

  @override
  String get replaceBoardTitle => 'Заменить схему на поле?';

  @override
  String get replaceBoardBody =>
      'В симуляторе есть сохранённая схема. Если загрузить новую, она будет потеряна.';

  @override
  String get keep => 'Оставить';

  @override
  String get replace => 'Заменить';

  @override
  String get removeConnections => 'Удалить соединения';

  @override
  String get deletePart => 'Удалить деталь';

  @override
  String get clearBoardTitle => 'Очистить поле?';

  @override
  String get clearBoardBody => 'Все детали будут удалены.';

  @override
  String get clear => 'Очистить';

  @override
  String get partSwitch => 'Переключатель';

  @override
  String get partLed => 'Светодиод';

  @override
  String get partConstant => 'Константа';

  @override
  String partGate(Object name) {
    return 'Элемент $name';
  }

  @override
  String get howToUse => 'Как пользоваться';

  @override
  String get howToUseTitle => 'Как пользоваться симулятором';

  @override
  String get howToUseBody =>
      '• Добавляй детали с нижней панели.\n• Перетащи деталь, чтобы её переместить.\n• Нажми на выход детали (справа), затем на вход (слева), чтобы соединить их.\n• Нажми на подключённый вход, чтобы отсоединить провод.\n• Нажми на переключатель, чтобы изменить его значение.\n• Удерживай деталь, чтобы изменить число входов или удалить её.\n• Масштабируй щипком, а для перемещения перетаскивай фон.\n\nПоле сохраняется автоматически.';

  @override
  String get gotIt => 'Понятно';

  @override
  String get clearBoard => 'Очистить поле';

  @override
  String get wireHint => 'Нажми на вход, к которому нужно подключить провод.';

  @override
  String get simulatorEmpty =>
      'Добавь переключатели, элементы и светодиод с нижней панели, чтобы начать.';

  @override
  String addPart(Object name) {
    return 'Добавить: $name';
  }

  @override
  String get share => 'Поделиться';

  @override
  String get shareText => 'Поделиться текстом';

  @override
  String get shareImage => 'Поделиться изображением';

  @override
  String get shareFooter => 'Решено в BoolLab';

  @override
  String get shareError => 'Не удалось поделиться.';

  @override
  String get stepsHeading => 'Шаги';

  @override
  String get moreOptions => 'Ещё';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get linkError => 'Не удалось открыть ссылку.';
}
