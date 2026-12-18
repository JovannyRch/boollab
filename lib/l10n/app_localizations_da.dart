// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Løs logik uden\nat springe trin over.';

  @override
  String get homeIntro =>
      'Skriv et udtryk, og gør det til en forklaring, du faktisk kan lære af.';

  @override
  String get expressionLabel => 'Boolesk udtryk';

  @override
  String get opNegation => 'Negation';

  @override
  String get opOpenParen => 'Åbn parentes';

  @override
  String get opCloseParen => 'Luk parentes';

  @override
  String get solveStepByStep => 'Løs trin for trin';

  @override
  String get recent => 'Seneste';

  @override
  String get tools => 'Værktøjer';

  @override
  String get toolsIntro =>
      'Alt, hvad du skal bruge for at øve og tjekke dine opgaver.';

  @override
  String get toolSimplify => 'Forenkl udtryk';

  @override
  String get toolSimplifyDesc => 'Love trin for trin, minimal SOP og POS';

  @override
  String get toolKarnaugh => 'Karnaugh-kort';

  @override
  String get toolKarnaughDesc => 'Gruppér og minimér 2 til 5 variabler';

  @override
  String get toolTruthTable => 'Sandhedstabel';

  @override
  String get toolTruthTableDesc =>
      'Flere udgange, ækvivalens og redigerbar tabel';

  @override
  String get toolCircuits => 'Logiske kredsløb';

  @override
  String get toolCircuitsDesc =>
      'Standard, kun NAND eller kun NOR, med simulering';

  @override
  String get toolSimulator => 'Kredsløbssimulator';

  @override
  String get toolSimulatorDesc =>
      'Byg dit kredsløb med kontakter, gates og LED\'er';

  @override
  String get toolNumbers => 'Talsystemer';

  @override
  String get toolNumbersDesc =>
      'Binær, oktal, decimal, hexadecimal og regneoperationer';

  @override
  String get toolLearn => 'Lær';

  @override
  String get toolLearnDesc => 'Gates, love og notation';

  @override
  String get history => 'Historik';

  @override
  String get language => 'Sprog';

  @override
  String get languageSystem => 'Systemets sprog';

  @override
  String get emptyMapTitle => 'Opret tomt kort';

  @override
  String get emptyMapBody => 'Vælg, hvor mange variabler funktionen skal have.';

  @override
  String variablesCount(Object count) {
    return '$count variabler';
  }

  @override
  String get errorEmptyExpression => 'Skriv et udtryk.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Højst $limit variabler understøttes.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Uventet symbol: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Ugyldigt symbol: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'En parentes er ikke lukket.';

  @override
  String get errorIncompleteExpression => 'Udtrykket er ufuldstændigt.';

  @override
  String get errorMapVariables => 'Karnaugh-kortet kræver 2 til 5 variabler.';

  @override
  String get errorInvalidTerms =>
      'Mintermer skal være gyldige og må ikke gentages.';

  @override
  String get errorEmptyNumber => 'Skriv et tal.';

  @override
  String errorInvalidDigit(Object digit) {
    return '»$digit« er ikke et gyldigt ciffer i denne base.';
  }

  @override
  String get errorBitwiseNegative =>
      'Bitvise operationer bruger ikke-negative tal.';

  @override
  String get errorDivisionByZero => 'Du kan ikke dividere med nul.';

  @override
  String get errorShiftTooLarge => 'Forskydningen er for stor.';

  @override
  String get errorAtLeastOneExpression => 'Skriv mindst ét udtryk.';

  @override
  String get solution => 'Løsning';

  @override
  String get copyResult => 'Kopiér resultat';

  @override
  String get resultCopied => 'Resultat kopieret';

  @override
  String get yourExpression => 'Dit udtryk';

  @override
  String get minimalSop => 'Minimal sum af produkter (SOP)';

  @override
  String get minimalPos => 'Minimalt produkt af summer (POS)';

  @override
  String get viewCircuit => 'Se logisk kredsløb';

  @override
  String get lawSimplification => 'Forenkling';

  @override
  String get lawsNone =>
      'Udtrykket kan ikke forenkles yderligere med den booleske algebras love.';

  @override
  String get lawsIntro =>
      'Hvert trin anvender én lov og viser den del, der ændres.';

  @override
  String get tabularMethod => 'Tabelmetoden (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Tjekker resultatet med den kanoniske form og grupperne.';

  @override
  String get truthTable => 'Sandhedstabel';

  @override
  String verified(Object result, Object count) {
    return 'Tjekket: f = $result stemmer med dit udtryk i alle $count kombinationer.';
  }

  @override
  String get stepOriginal => 'Oprindeligt udtryk';

  @override
  String get stepEvaluate => 'Evaluér kombinationer';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'Tabellen afprøver $count kombinationer og beholder de rækker, hvor udgangen er $value.';
  }

  @override
  String get stepCanonical => 'Opbyg den kanoniske form';

  @override
  String stepGroup(Object index) {
    return 'Forenkl gruppe $index';
  }

  @override
  String get stepMinimal => 'Minimalt resultat';

  @override
  String get stepNoRedundant => 'Der er ingen overflødige grupper tilbage.';

  @override
  String stepPosGroup(Object term) {
    return 'Gruppen fjerner de variabler, der skifter, og beholder $term.';
  }

  @override
  String get noteDistributive => 'Distributiv';

  @override
  String get noteComplement => 'Komplement';

  @override
  String get noteIdentity => 'Identitet';

  @override
  String noteEliminated(Object variables) {
    return '$variables skifter og går ud med hinanden ved komplement';
  }

  @override
  String get noteUnique => 'Ingen anden kombination er mulig.';

  @override
  String get lawConstantNegation => 'Negation af konstant';

  @override
  String get lawAnnulment => 'Annullering';

  @override
  String get lawIdentity => 'Identitet';

  @override
  String get lawXorConstant => 'XOR med konstant';

  @override
  String get lawDoubleNegation => 'Dobbelt negation';

  @override
  String get lawIdempotence => 'Idempotens';

  @override
  String get lawXorSelf => 'XOR med sig selv';

  @override
  String get lawComplement => 'Komplement';

  @override
  String get lawAbsorption => 'Absorption';

  @override
  String get lawAdjacency => 'Distributiv og komplement';

  @override
  String get lawConsensus => 'Konsensus';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'Negation af XOR';

  @override
  String get lawXorDefinition => 'Definition af XOR';

  @override
  String get lawDistributive => 'Distributiv';

  @override
  String get lawMinimalCover => 'Minimal dækning (konsensus / primimplikanter)';

  @override
  String get lawCommutative => 'Kommutativ';

  @override
  String get lawAssociative => 'Associativ';

  @override
  String get karnaughMap => 'Karnaugh-kort';

  @override
  String get sopOnes => 'SOP · ettaller';

  @override
  String get posZeros => 'POS · nuller';

  @override
  String get grayOrder => 'Gray-rækkefølge';

  @override
  String get kmapHint =>
      'Tryk på en celle for at skifte mellem 0, 1 og X (ligegyldig). Modsatte kanter er også naboer.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Rækker $rows · Kolonner $columns';
  }

  @override
  String get kmapSwipe => 'Swipe for at se alle 32 celler';

  @override
  String get kmapWrapHint =>
      'Samme farve på modsatte kanter betyder, at gruppen fortsætter på den anden side.';

  @override
  String get kmapGroupsOnes => 'Minimale grupper af ettaller';

  @override
  String get kmapGroupsZeros => 'Minimale grupper af nuller';

  @override
  String kmapNoGroups(Object result) {
    return 'Der kræves ingen grupper. Den forenklede funktion er $result.';
  }

  @override
  String get result => 'Resultat';

  @override
  String kmapCellHint(Object value) {
    return 'Skift til $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minterm $minterm, $assignment, værdi $value';
  }

  @override
  String get kmapDontCare => 'X, ligegyldig';

  @override
  String kmapCellGroups(Object groups) {
    return 'grupper $groups';
  }

  @override
  String get logicCircuit => 'Logisk kredsløb';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'Kun NAND';

  @override
  String get circuitNorOnly => 'Kun NOR';

  @override
  String get circuitSimplified => 'Forenklet';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimal sum af produkter med AND, OR og NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Følger udtrykkets struktur, som du skrev det.';

  @override
  String get circuitNandDesc =>
      'NAND–NAND-form: den minimale sum af produkter med én slags gate.';

  @override
  String get circuitNorDesc =>
      'NOR–NOR-form: det minimale produkt af summer med én slags gate.';

  @override
  String get circuitZoomHint =>
      'Knib for at zoome. Tryk på en indgang for at ændre dens værdi.';

  @override
  String get statGates => 'Gates';

  @override
  String get statInputs => 'Indgange';

  @override
  String get statOutput => 'Udgang';

  @override
  String get editInSimulator => 'Redigér i simulatoren';

  @override
  String get inputs => 'Indgange';

  @override
  String get tabExpressions => 'Udtryk';

  @override
  String get tabEditable => 'Redigerbar tabel';

  @override
  String outputLabel(Object index) {
    return 'Udgang f$index';
  }

  @override
  String get expression => 'Udtryk';

  @override
  String get removeOutput => 'Fjern udgang';

  @override
  String get addOutput => 'Tilføj udgang';

  @override
  String get calculate => 'Beregn';

  @override
  String outputsEquivalent(Object count) {
    return 'De $count udgange er ækvivalente: de stemmer overens i alle rækker.';
  }

  @override
  String get outputsDiffer =>
      'Udgangene er ikke ækvivalente. De fremhævede rækker viser, hvor de er forskellige.';

  @override
  String get minimalForms => 'Minimale former';

  @override
  String get variables => 'Variabler';

  @override
  String get editableHint =>
      'Tryk på en værdi af f for at skifte mellem 0, 1 og X (ligegyldig).';

  @override
  String get allZero => 'Alle 0';

  @override
  String get allOne => 'Alle 1';

  @override
  String get sopMinimal => 'Minimal SOP';

  @override
  String get posMinimal => 'Minimal POS';

  @override
  String get kmapShort => 'K-kort';

  @override
  String get circuit => 'Kredsløb';

  @override
  String get numberSystems => 'Talsystemer';

  @override
  String get tabConvert => 'Konvertér';

  @override
  String get tabOperate => 'Regn';

  @override
  String get baseBinary => 'Binær';

  @override
  String get baseOctal => 'Oktal';

  @override
  String get baseDecimal => 'Decimal';

  @override
  String get baseHex => 'Hexadecimal';

  @override
  String numberIn(Object base) {
    return 'Tal i $base';
  }

  @override
  String get procedure => 'Fremgangsmåde';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → decimal (potenser af $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Decimal → $base (division med $radix)';
  }

  @override
  String get twosComplement => '2\'s komplement';

  @override
  String bitsCount(Object count) {
    return '$count bit';
  }

  @override
  String twosNegative(Object value) {
    return 'Vend bittene i $value, og læg 1 til.';
  }

  @override
  String get twosPositive => 'Positivt: fortegnsbitten er 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Kan ikke være i $bits bit (interval $min til $max).';
  }

  @override
  String get firstNumber => 'Første tal';

  @override
  String get secondNumber => 'Andet tal';

  @override
  String get shiftPositions => 'Positioner (decimal)';

  @override
  String remainderLine(Object value) {
    return 'Rest: $value';
  }

  @override
  String get bitwise => 'Bit for bit';

  @override
  String copyValue(Object base) {
    return 'Kopiér $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base kopieret';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   rest $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Rester nedefra og op: $digits';
  }

  @override
  String get opAdd => 'Addition';

  @override
  String get opSubtract => 'Subtraktion';

  @override
  String get opMultiply => 'Multiplikation';

  @override
  String get opDivide => 'Heltalsdivision';

  @override
  String opBitwise(Object name) {
    return 'Bitvis $name';
  }

  @override
  String get opShiftLeft => 'Skift til venstre';

  @override
  String get opShiftRight => 'Skift til højre';

  @override
  String get historyClearTitle => 'Ryd hele historikken?';

  @override
  String get cannotUndo => 'Det kan ikke fortrydes.';

  @override
  String get cancel => 'Annuller';

  @override
  String get delete => 'Slet';

  @override
  String get clearAll => 'Ryd alt';

  @override
  String get historyEmpty =>
      'De udtryk, du løser, vises her. De gemmes automatisk på din telefon.';

  @override
  String get learn => 'Lær';

  @override
  String get logicGates => 'Logiske gates';

  @override
  String get gatesHint => 'Tryk på en gate for at se dens sandhedstabel.';

  @override
  String get booleanLaws => 'Den booleske algebras love';

  @override
  String get lawsHint => 'Hver lov har et eksempel, du kan løse trin for trin.';

  @override
  String get notation => 'Tilladt notation';

  @override
  String get tryIt => 'Prøv';

  @override
  String get constants => 'Konstanter';

  @override
  String get gateNotDesc =>
      'Inverterer indgangen: 1 bliver til 0, og 0 bliver til 1.';

  @override
  String get gateAndDesc => 'Giver kun 1, hvis alle indgange er 1.';

  @override
  String get gateOrDesc => 'Giver 1, hvis mindst én indgang er 1.';

  @override
  String get gateXorDesc => 'Giver 1, når indgangene er forskellige.';

  @override
  String get gateNandDesc =>
      'Negeret AND. Den er universel: Ethvert kredsløb kan bygges med den.';

  @override
  String get gateNorDesc => 'Negeret OR. Den er også universel.';

  @override
  String get gateXnorDesc => 'Negeret XOR: Giver 1, når indgangene er ens.';

  @override
  String get simulator => 'Simulator';

  @override
  String get replaceBoardTitle => 'Erstat brættet?';

  @override
  String get replaceBoardBody =>
      'Simulatoren har et gemt kredsløb. Hvis du indlæser det nye, bliver det erstattet.';

  @override
  String get keep => 'Behold';

  @override
  String get replace => 'Erstat';

  @override
  String get removeConnections => 'Fjern dens forbindelser';

  @override
  String get deletePart => 'Slet komponent';

  @override
  String get clearBoardTitle => 'Ryd brættet?';

  @override
  String get clearBoardBody => 'Alle komponenter fjernes.';

  @override
  String get clear => 'Ryd';

  @override
  String get partSwitch => 'Kontakt';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Konstant';

  @override
  String partGate(Object name) {
    return '$name-gate';
  }

  @override
  String get howToUse => 'Sådan gør du';

  @override
  String get howToUseTitle => 'Sådan bruger du simulatoren';

  @override
  String get howToUseBody =>
      '• Tilføj komponenter fra bjælken nederst.\n• Træk en komponent for at flytte den.\n• Tryk på en komponents udgang (højre) og derefter på en indgang (venstre) for at forbinde dem.\n• Tryk på en forbundet indgang for at fjerne dens ledning.\n• Tryk på en kontakt for at ændre dens værdi.\n• Hold fingeren på en komponent for at ændre dens indgange eller slette den.\n• Knib for at zoome, og træk i baggrunden for at flytte rundt.\n\nBrættet gemmes automatisk.';

  @override
  String get gotIt => 'Forstået';

  @override
  String get clearBoard => 'Ryd brættet';

  @override
  String get wireHint => 'Tryk på den indgang, du vil forbinde ledningen til.';

  @override
  String get simulatorEmpty =>
      'Tilføj kontakter, gates og en LED fra bjælken nederst for at komme i gang.';

  @override
  String addPart(Object name) {
    return 'Tilføj $name';
  }

  @override
  String get share => 'Del';

  @override
  String get shareText => 'Del som tekst';

  @override
  String get shareImage => 'Del som billede';

  @override
  String get shareFooter => 'Løst med BoolLab';

  @override
  String get shareError => 'Kunne ikke dele.';

  @override
  String get stepsHeading => 'Trin';

  @override
  String get moreOptions => 'Flere muligheder';

  @override
  String get privacyPolicy => 'Privatlivspolitik';

  @override
  String get linkError => 'Linket kunne ikke åbnes.';
}
