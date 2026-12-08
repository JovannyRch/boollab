// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Solve logic without\nskipping the steps.';

  @override
  String get homeIntro =>
      'Type an expression and turn it into an explanation you can actually study.';

  @override
  String get expressionLabel => 'Boolean expression';

  @override
  String get opNegation => 'Negation';

  @override
  String get opOpenParen => 'Open parenthesis';

  @override
  String get opCloseParen => 'Close parenthesis';

  @override
  String get solveStepByStep => 'Solve step by step';

  @override
  String get recent => 'Recent';

  @override
  String get tools => 'Tools';

  @override
  String get toolsIntro =>
      'Everything you need to practice and check your exercises.';

  @override
  String get toolSimplify => 'Simplify expressions';

  @override
  String get toolSimplifyDesc => 'Step-by-step laws, minimal SOP and POS';

  @override
  String get toolKarnaugh => 'Karnaugh map';

  @override
  String get toolKarnaughDesc => 'Group and minimize 2 to 5 variables';

  @override
  String get toolTruthTable => 'Truth table';

  @override
  String get toolTruthTableDesc =>
      'Multiple outputs, equivalence and an editable table';

  @override
  String get toolCircuits => 'Logic circuits';

  @override
  String get toolCircuitsDesc =>
      'Standard, NAND-only or NOR-only, with simulation';

  @override
  String get toolSimulator => 'Circuit simulator';

  @override
  String get toolSimulatorDesc =>
      'Build your circuit with switches, gates and LEDs';

  @override
  String get toolNumbers => 'Number systems';

  @override
  String get toolNumbersDesc =>
      'Binary, octal, decimal, hexadecimal and operations';

  @override
  String get toolLearn => 'Learn';

  @override
  String get toolLearnDesc => 'Gates, laws and notation';

  @override
  String get history => 'History';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System language';

  @override
  String get emptyMapTitle => 'Create an empty map';

  @override
  String get emptyMapBody =>
      'Choose how many variables the function will have.';

  @override
  String variablesCount(Object count) {
    return '$count variables';
  }

  @override
  String get errorEmptyExpression => 'Enter an expression.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Up to $limit variables are supported.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Unexpected symbol: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Invalid symbol: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'A parenthesis is not closed.';

  @override
  String get errorIncompleteExpression => 'The expression is incomplete.';

  @override
  String get errorMapVariables => 'The Karnaugh map needs 2 to 5 variables.';

  @override
  String get errorInvalidTerms => 'Minterms must be valid and not repeated.';

  @override
  String get errorEmptyNumber => 'Enter a number.';

  @override
  String errorInvalidDigit(Object digit) {
    return '“$digit” is not a valid digit in this base.';
  }

  @override
  String get errorBitwiseNegative =>
      'Bitwise operations use non-negative numbers.';

  @override
  String get errorDivisionByZero => 'You can\'t divide by zero.';

  @override
  String get errorShiftTooLarge => 'Shift is too large.';

  @override
  String get errorAtLeastOneExpression => 'Enter at least one expression.';

  @override
  String get solution => 'Solution';

  @override
  String get copyResult => 'Copy result';

  @override
  String get resultCopied => 'Result copied';

  @override
  String get yourExpression => 'Your expression';

  @override
  String get minimalSop => 'Minimal sum of products (SOP)';

  @override
  String get minimalPos => 'Minimal product of sums (POS)';

  @override
  String get viewCircuit => 'View logic circuit';

  @override
  String get lawSimplification => 'Simplification';

  @override
  String get lawsNone =>
      'The expression can\'t be simplified further with the laws of Boolean algebra.';

  @override
  String get lawsIntro =>
      'Each step applies one law and shows the part that changes.';

  @override
  String get tabularMethod => 'Tabular method (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Checks the result with the canonical form and the groups.';

  @override
  String get truthTable => 'Truth table';

  @override
  String verified(Object result, Object count) {
    return 'Verified: f = $result matches your expression in all $count combinations.';
  }

  @override
  String get stepOriginal => 'Original expression';

  @override
  String get stepEvaluate => 'Evaluate combinations';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'The table tries $count combinations and keeps the rows whose output is $value.';
  }

  @override
  String get stepCanonical => 'Build the canonical form';

  @override
  String stepGroup(Object index) {
    return 'Simplify group $index';
  }

  @override
  String get stepMinimal => 'Minimal result';

  @override
  String get stepNoRedundant => 'No redundant groups remain.';

  @override
  String stepPosGroup(Object term) {
    return 'The group removes the variables that change and keeps $term.';
  }

  @override
  String get noteDistributive => 'Distributive';

  @override
  String get noteComplement => 'Complement';

  @override
  String get noteIdentity => 'Identity';

  @override
  String noteEliminated(Object variables) {
    return '$variables change and cancel out by complement';
  }

  @override
  String get noteUnique => 'No other combination applies.';

  @override
  String get lawConstantNegation => 'Constant negation';

  @override
  String get lawAnnulment => 'Annulment';

  @override
  String get lawIdentity => 'Identity';

  @override
  String get lawXorConstant => 'XOR with a constant';

  @override
  String get lawDoubleNegation => 'Double negation';

  @override
  String get lawIdempotence => 'Idempotence';

  @override
  String get lawXorSelf => 'XOR with itself';

  @override
  String get lawComplement => 'Complement';

  @override
  String get lawAbsorption => 'Absorption';

  @override
  String get lawAdjacency => 'Distributive and complement';

  @override
  String get lawConsensus => 'Consensus';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'XOR negation';

  @override
  String get lawXorDefinition => 'XOR definition';

  @override
  String get lawDistributive => 'Distributive';

  @override
  String get lawMinimalCover => 'Minimal cover (consensus / prime implicants)';

  @override
  String get lawCommutative => 'Commutative';

  @override
  String get lawAssociative => 'Associative';

  @override
  String get karnaughMap => 'Karnaugh map';

  @override
  String get sopOnes => 'SOP · ones';

  @override
  String get posZeros => 'POS · zeros';

  @override
  String get grayOrder => 'Gray order';

  @override
  String get kmapHint =>
      'Tap a cell to cycle 0, 1 and X (don\'t care). Opposite edges are neighbors too.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Rows $rows · Columns $columns';
  }

  @override
  String get kmapSwipe => 'Swipe to see all 32 cells';

  @override
  String get kmapWrapHint =>
      'The same color on opposite edges means the group wraps around.';

  @override
  String get kmapGroupsOnes => 'Minimal groups of ones';

  @override
  String get kmapGroupsZeros => 'Minimal groups of zeros';

  @override
  String kmapNoGroups(Object result) {
    return 'No groups are needed. The simplified function is $result.';
  }

  @override
  String get result => 'Result';

  @override
  String kmapCellHint(Object value) {
    return 'Change to $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minterm $minterm, $assignment, value $value';
  }

  @override
  String get kmapDontCare => 'X, don\'t care';

  @override
  String kmapCellGroups(Object groups) {
    return 'groups $groups';
  }

  @override
  String get logicCircuit => 'Logic circuit';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'NAND only';

  @override
  String get circuitNorOnly => 'NOR only';

  @override
  String get circuitSimplified => 'Simplified';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimal sum of products with AND, OR and NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Follows the structure of the expression as you wrote it.';

  @override
  String get circuitNandDesc =>
      'NAND–NAND form: the minimal sum of products with a single kind of gate.';

  @override
  String get circuitNorDesc =>
      'NOR–NOR form: the minimal product of sums with a single kind of gate.';

  @override
  String get circuitZoomHint =>
      'Pinch to zoom. Tap an input to change its value.';

  @override
  String get statGates => 'Gates';

  @override
  String get statInputs => 'Inputs';

  @override
  String get statOutput => 'Output';

  @override
  String get editInSimulator => 'Edit in the simulator';

  @override
  String get inputs => 'Inputs';

  @override
  String get tabExpressions => 'Expressions';

  @override
  String get tabEditable => 'Editable table';

  @override
  String outputLabel(Object index) {
    return 'Output f$index';
  }

  @override
  String get expression => 'Expression';

  @override
  String get removeOutput => 'Remove output';

  @override
  String get addOutput => 'Add output';

  @override
  String get calculate => 'Calculate';

  @override
  String outputsEquivalent(Object count) {
    return 'The $count outputs are equivalent: they match in every row.';
  }

  @override
  String get outputsDiffer =>
      'The outputs are not equivalent. Highlighted rows are where they differ.';

  @override
  String get minimalForms => 'Minimal forms';

  @override
  String get variables => 'Variables';

  @override
  String get editableHint =>
      'Tap a value of f to cycle 0, 1 and X (don\'t care).';

  @override
  String get allZero => 'All 0';

  @override
  String get allOne => 'All 1';

  @override
  String get sopMinimal => 'Minimal SOP';

  @override
  String get posMinimal => 'Minimal POS';

  @override
  String get kmapShort => 'K-map';

  @override
  String get circuit => 'Circuit';

  @override
  String get numberSystems => 'Number systems';

  @override
  String get tabConvert => 'Convert';

  @override
  String get tabOperate => 'Operate';

  @override
  String get baseBinary => 'Binary';

  @override
  String get baseOctal => 'Octal';

  @override
  String get baseDecimal => 'Decimal';

  @override
  String get baseHex => 'Hexadecimal';

  @override
  String numberIn(Object base) {
    return 'Number in $base';
  }

  @override
  String get procedure => 'Procedure';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → decimal (powers of $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Decimal → $base (division by $radix)';
  }

  @override
  String get twosComplement => 'Two\'s complement';

  @override
  String bitsCount(Object count) {
    return '$count bits';
  }

  @override
  String twosNegative(Object value) {
    return 'Invert the bits of $value and add 1.';
  }

  @override
  String get twosPositive => 'Positive: the sign bit is 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Doesn\'t fit in $bits bits (range $min to $max).';
  }

  @override
  String get firstNumber => 'First number';

  @override
  String get secondNumber => 'Second number';

  @override
  String get shiftPositions => 'Positions (decimal)';

  @override
  String remainderLine(Object value) {
    return 'Remainder: $value';
  }

  @override
  String get bitwise => 'Bit by bit';

  @override
  String copyValue(Object base) {
    return 'Copy $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base copied';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   remainder $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Remainders from bottom to top: $digits';
  }

  @override
  String get opAdd => 'Addition';

  @override
  String get opSubtract => 'Subtraction';

  @override
  String get opMultiply => 'Multiplication';

  @override
  String get opDivide => 'Integer division';

  @override
  String opBitwise(Object name) {
    return 'Bitwise $name';
  }

  @override
  String get opShiftLeft => 'Shift left';

  @override
  String get opShiftRight => 'Shift right';

  @override
  String get historyClearTitle => 'Clear all history?';

  @override
  String get cannotUndo => 'This can\'t be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get clearAll => 'Clear all';

  @override
  String get historyEmpty =>
      'Expressions you solve will appear here. They\'re saved automatically on your phone.';

  @override
  String get learn => 'Learn';

  @override
  String get logicGates => 'Logic gates';

  @override
  String get gatesHint => 'Tap a gate to see its truth table.';

  @override
  String get booleanLaws => 'Laws of Boolean algebra';

  @override
  String get lawsHint => 'Each law has an example you can solve step by step.';

  @override
  String get notation => 'Accepted notation';

  @override
  String get tryIt => 'Try it';

  @override
  String get constants => 'Constants';

  @override
  String get gateNotDesc => 'Inverts the input: 1 becomes 0 and 0 becomes 1.';

  @override
  String get gateAndDesc => 'Outputs 1 only if all its inputs are 1.';

  @override
  String get gateOrDesc => 'Outputs 1 if at least one input is 1.';

  @override
  String get gateXorDesc => 'Outputs 1 when the inputs differ.';

  @override
  String get gateNandDesc =>
      'Negated AND. It\'s universal: any circuit can be built with it.';

  @override
  String get gateNorDesc => 'Negated OR. It\'s also universal.';

  @override
  String get gateXnorDesc =>
      'Negated XOR: outputs 1 when the inputs are equal.';

  @override
  String get simulator => 'Simulator';

  @override
  String get replaceBoardTitle => 'Replace the board?';

  @override
  String get replaceBoardBody =>
      'The simulator has a saved circuit. Loading the new one will replace it.';

  @override
  String get keep => 'Keep';

  @override
  String get replace => 'Replace';

  @override
  String get removeConnections => 'Remove its connections';

  @override
  String get deletePart => 'Delete part';

  @override
  String get clearBoardTitle => 'Clear the board?';

  @override
  String get clearBoardBody => 'All parts will be removed.';

  @override
  String get clear => 'Clear';

  @override
  String get partSwitch => 'Switch';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Constant';

  @override
  String partGate(Object name) {
    return '$name gate';
  }

  @override
  String get howToUse => 'How to use it';

  @override
  String get howToUseTitle => 'How to use the simulator';

  @override
  String get howToUseBody =>
      '• Add parts from the bottom bar.\n• Drag a part to move it.\n• Tap a part\'s output (right) and then an input (left) to connect them.\n• Tap a connected input to release its wire.\n• Tap a switch to change its value.\n• Long-press a part to change its inputs or delete it.\n• Pinch to zoom and drag the background to move around.\n\nThe board is saved automatically.';

  @override
  String get gotIt => 'Got it';

  @override
  String get clearBoard => 'Clear board';

  @override
  String get wireHint => 'Tap the input you want to connect the wire to.';

  @override
  String get simulatorEmpty =>
      'Add switches, gates and an LED from the bottom bar to get started.';

  @override
  String addPart(Object name) {
    return 'Add $name';
  }

  @override
  String get share => 'Share';

  @override
  String get shareText => 'Share as text';

  @override
  String get shareImage => 'Share as image';

  @override
  String get shareFooter => 'Solved with BoolLab';

  @override
  String get shareError => 'Couldn\'t share.';

  @override
  String get stepsHeading => 'Steps';

  @override
  String get pro => 'BoolLab Pro';

  @override
  String get proTitle => 'Study without ads';

  @override
  String get proSubtitle => 'Pay once and BoolLab stays ad-free forever.';

  @override
  String get proBenefitNoAds => 'No banners or full-screen ads';

  @override
  String get proBenefitOnce => 'One-time payment, no subscription';

  @override
  String get proBenefitRestore =>
      'Restored when you reinstall with the same Google account';

  @override
  String get proBenefitSupport => 'You support the development of new tools';

  @override
  String proBuy(String price) {
    return 'Buy for $price';
  }

  @override
  String get proBuyNoPrice => 'Buy BoolLab Pro';

  @override
  String get proRestore => 'Restore purchase';

  @override
  String get proActive => 'You have BoolLab Pro';

  @override
  String get proActiveBody =>
      'Thanks for your support. You won\'t see ads in the app.';

  @override
  String get proStoreUnavailable =>
      'Google Play isn\'t available right now. Check your connection.';

  @override
  String get proPending => 'Processing the purchase…';

  @override
  String get proPurchased => 'Thank you! You now have BoolLab Pro.';

  @override
  String get proRestored => 'Purchase restored.';

  @override
  String get proError => 'The purchase couldn\'t be completed. Try again.';

  @override
  String get proNotFound =>
      'We couldn\'t find a BoolLab Pro purchase on this account.';

  @override
  String get moreOptions => 'More options';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get adPrivacy => 'Ad privacy';

  @override
  String get linkError => 'The link couldn\'t be opened.';
}
