// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Löse Logik, ohne\nSchritte zu überspringen.';

  @override
  String get homeIntro =>
      'Gib einen Ausdruck ein und mach daraus eine Erklärung, mit der du wirklich lernen kannst.';

  @override
  String get expressionLabel => 'Boolescher Ausdruck';

  @override
  String get opNegation => 'Negation';

  @override
  String get opOpenParen => 'Klammer öffnen';

  @override
  String get opCloseParen => 'Klammer schließen';

  @override
  String get solveStepByStep => 'Schritt für Schritt lösen';

  @override
  String get recent => 'Zuletzt';

  @override
  String get tools => 'Werkzeuge';

  @override
  String get toolsIntro =>
      'Alles, was du zum Üben und Überprüfen deiner Aufgaben brauchst.';

  @override
  String get toolSimplify => 'Ausdrücke vereinfachen';

  @override
  String get toolSimplifyDesc =>
      'Gesetze Schritt für Schritt, minimale SOP und POS';

  @override
  String get toolKarnaugh => 'KV-Diagramm';

  @override
  String get toolKarnaughDesc => 'Gruppiere und minimiere 2 bis 5 Variablen';

  @override
  String get toolTruthTable => 'Wahrheitstabelle';

  @override
  String get toolTruthTableDesc =>
      'Mehrere Ausgänge, Äquivalenz und bearbeitbare Tabelle';

  @override
  String get toolCircuits => 'Logikschaltungen';

  @override
  String get toolCircuitsDesc =>
      'Standard, nur NAND oder nur NOR, mit Simulation';

  @override
  String get toolSimulator => 'Schaltungssimulator';

  @override
  String get toolSimulatorDesc =>
      'Bau deine Schaltung mit Schaltern, Gattern und LEDs';

  @override
  String get toolNumbers => 'Zahlensysteme';

  @override
  String get toolNumbersDesc =>
      'Binär, oktal, dezimal, hexadezimal und Rechenarten';

  @override
  String get toolLearn => 'Lernen';

  @override
  String get toolLearnDesc => 'Gatter, Gesetze und Notation';

  @override
  String get history => 'Verlauf';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get emptyMapTitle => 'Leeres Diagramm erstellen';

  @override
  String get emptyMapBody =>
      'Wähle, wie viele Variablen die Funktion haben soll.';

  @override
  String variablesCount(Object count) {
    return '$count Variablen';
  }

  @override
  String get errorEmptyExpression => 'Gib einen Ausdruck ein.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Bis zu $limit Variablen werden unterstützt.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Unerwartetes Symbol: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Ungültiges Symbol: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Eine Klammer ist nicht geschlossen.';

  @override
  String get errorIncompleteExpression => 'Der Ausdruck ist unvollständig.';

  @override
  String get errorMapVariables => 'Das KV-Diagramm braucht 2 bis 5 Variablen.';

  @override
  String get errorInvalidTerms =>
      'Minterme müssen gültig sein und dürfen sich nicht wiederholen.';

  @override
  String get errorEmptyNumber => 'Gib eine Zahl ein.';

  @override
  String errorInvalidDigit(Object digit) {
    return '„$digit“ ist in dieser Basis keine gültige Ziffer.';
  }

  @override
  String get errorBitwiseNegative =>
      'Bitweise Operationen verwenden nicht negative Zahlen.';

  @override
  String get errorDivisionByZero => 'Durch null kann man nicht teilen.';

  @override
  String get errorShiftTooLarge => 'Verschiebung ist zu groß.';

  @override
  String get errorAtLeastOneExpression => 'Gib mindestens einen Ausdruck ein.';

  @override
  String get solution => 'Lösung';

  @override
  String get copyResult => 'Ergebnis kopieren';

  @override
  String get resultCopied => 'Ergebnis kopiert';

  @override
  String get yourExpression => 'Dein Ausdruck';

  @override
  String get minimalSop => 'Minimale Summe von Produkten (SOP)';

  @override
  String get minimalPos => 'Minimales Produkt von Summen (POS)';

  @override
  String get viewCircuit => 'Logikschaltung ansehen';

  @override
  String get lawSimplification => 'Vereinfachung';

  @override
  String get lawsNone =>
      'Der Ausdruck lässt sich mit den Gesetzen der booleschen Algebra nicht weiter vereinfachen.';

  @override
  String get lawsIntro =>
      'Jeder Schritt wendet ein Gesetz an und zeigt den Teil, der sich ändert.';

  @override
  String get tabularMethod => 'Tabellenverfahren (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Prüft das Ergebnis mit der kanonischen Form und den Gruppen.';

  @override
  String get truthTable => 'Wahrheitstabelle';

  @override
  String verified(Object result, Object count) {
    return 'Geprüft: f = $result stimmt in allen $count Kombinationen mit deinem Ausdruck überein.';
  }

  @override
  String get stepOriginal => 'Ursprünglicher Ausdruck';

  @override
  String get stepEvaluate => 'Kombinationen auswerten';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'Die Tabelle prüft $count Kombinationen und behält die Zeilen, deren Ausgang $value ist.';
  }

  @override
  String get stepCanonical => 'Kanonische Form aufstellen';

  @override
  String stepGroup(Object index) {
    return 'Gruppe $index vereinfachen';
  }

  @override
  String get stepMinimal => 'Minimales Ergebnis';

  @override
  String get stepNoRedundant => 'Es bleiben keine redundanten Gruppen übrig.';

  @override
  String stepPosGroup(Object term) {
    return 'Die Gruppe entfernt die Variablen, die sich ändern, und behält $term.';
  }

  @override
  String get noteDistributive => 'Distributivgesetz';

  @override
  String get noteComplement => 'Komplement';

  @override
  String get noteIdentity => 'Neutrales Element';

  @override
  String noteEliminated(Object variables) {
    return '$variables ändern sich und fallen durch das Komplement weg';
  }

  @override
  String get noteUnique => 'Keine andere Kombination möglich.';

  @override
  String get lawConstantNegation => 'Negation einer Konstante';

  @override
  String get lawAnnulment => 'Extremalgesetz';

  @override
  String get lawIdentity => 'Neutrales Element';

  @override
  String get lawXorConstant => 'XOR mit Konstante';

  @override
  String get lawDoubleNegation => 'Doppelte Negation';

  @override
  String get lawIdempotence => 'Idempotenz';

  @override
  String get lawXorSelf => 'XOR mit sich selbst';

  @override
  String get lawComplement => 'Komplement';

  @override
  String get lawAbsorption => 'Absorption';

  @override
  String get lawAdjacency => 'Distributiv und Komplement';

  @override
  String get lawConsensus => 'Konsensus';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'XOR-Negation';

  @override
  String get lawXorDefinition => 'XOR-Definition';

  @override
  String get lawDistributive => 'Distributivgesetz';

  @override
  String get lawMinimalCover =>
      'Minimale Überdeckung (Konsensus / Primimplikanten)';

  @override
  String get lawCommutative => 'Kommutativgesetz';

  @override
  String get lawAssociative => 'Assoziativgesetz';

  @override
  String get karnaughMap => 'KV-Diagramm';

  @override
  String get sopOnes => 'SOP · Einsen';

  @override
  String get posZeros => 'POS · Nullen';

  @override
  String get grayOrder => 'Gray-Reihenfolge';

  @override
  String get kmapHint =>
      'Tippe auf eine Zelle, um zwischen 0, 1 und X (egal) zu wechseln. Gegenüberliegende Ränder sind auch Nachbarn.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Zeilen $rows · Spalten $columns';
  }

  @override
  String get kmapSwipe => 'Wische, um alle 32 Zellen zu sehen';

  @override
  String get kmapWrapHint =>
      'Dieselbe Farbe an gegenüberliegenden Rändern bedeutet, dass die Gruppe auf der anderen Seite weitergeht.';

  @override
  String get kmapGroupsOnes => 'Minimale Gruppen von Einsen';

  @override
  String get kmapGroupsZeros => 'Minimale Gruppen von Nullen';

  @override
  String kmapNoGroups(Object result) {
    return 'Keine Gruppen nötig. Die vereinfachte Funktion ist $result.';
  }

  @override
  String get result => 'Ergebnis';

  @override
  String kmapCellHint(Object value) {
    return 'Auf $value ändern';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minterm $minterm, $assignment, Wert $value';
  }

  @override
  String get kmapDontCare => 'X, egal';

  @override
  String kmapCellGroups(Object groups) {
    return 'Gruppen $groups';
  }

  @override
  String get logicCircuit => 'Logikschaltung';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'Nur NAND';

  @override
  String get circuitNorOnly => 'Nur NOR';

  @override
  String get circuitSimplified => 'Vereinfacht';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimale Summe von Produkten mit AND, OR und NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Folgt der Struktur des Ausdrucks, so wie du ihn geschrieben hast.';

  @override
  String get circuitNandDesc =>
      'NAND–NAND-Form: die minimale Summe von Produkten mit nur einer Gatterart.';

  @override
  String get circuitNorDesc =>
      'NOR–NOR-Form: das minimale Produkt von Summen mit nur einer Gatterart.';

  @override
  String get circuitZoomHint =>
      'Zum Zoomen zwei Finger spreizen. Tippe auf einen Eingang, um seinen Wert zu ändern.';

  @override
  String get statGates => 'Gatter';

  @override
  String get statInputs => 'Eingänge';

  @override
  String get statOutput => 'Ausgang';

  @override
  String get editInSimulator => 'Im Simulator bearbeiten';

  @override
  String get inputs => 'Eingänge';

  @override
  String get tabExpressions => 'Ausdrücke';

  @override
  String get tabEditable => 'Bearbeitbare Tabelle';

  @override
  String outputLabel(Object index) {
    return 'Ausgang f$index';
  }

  @override
  String get expression => 'Ausdruck';

  @override
  String get removeOutput => 'Ausgang entfernen';

  @override
  String get addOutput => 'Ausgang hinzufügen';

  @override
  String get calculate => 'Berechnen';

  @override
  String outputsEquivalent(Object count) {
    return 'Die $count Ausgänge sind äquivalent: Sie stimmen in jeder Zeile überein.';
  }

  @override
  String get outputsDiffer =>
      'Die Ausgänge sind nicht äquivalent. Die markierten Zeilen zeigen, wo sie sich unterscheiden.';

  @override
  String get minimalForms => 'Minimalformen';

  @override
  String get variables => 'Variablen';

  @override
  String get editableHint =>
      'Tippe auf einen Wert von f, um zwischen 0, 1 und X (egal) zu wechseln.';

  @override
  String get allZero => 'Alle auf 0';

  @override
  String get allOne => 'Alle auf 1';

  @override
  String get sopMinimal => 'Minimale SOP';

  @override
  String get posMinimal => 'Minimale POS';

  @override
  String get kmapShort => 'KV-Diagramm';

  @override
  String get circuit => 'Schaltung';

  @override
  String get numberSystems => 'Zahlensysteme';

  @override
  String get tabConvert => 'Umrechnen';

  @override
  String get tabOperate => 'Rechnen';

  @override
  String get baseBinary => 'Binär';

  @override
  String get baseOctal => 'Oktal';

  @override
  String get baseDecimal => 'Dezimal';

  @override
  String get baseHex => 'Hexadezimal';

  @override
  String numberIn(Object base) {
    return 'Zahl in $base';
  }

  @override
  String get procedure => 'Rechenweg';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → dezimal (Potenzen von $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Dezimal → $base (Division durch $radix)';
  }

  @override
  String get twosComplement => 'Zweierkomplement';

  @override
  String bitsCount(Object count) {
    return '$count Bit';
  }

  @override
  String twosNegative(Object value) {
    return 'Die Bits von $value werden invertiert und 1 addiert.';
  }

  @override
  String get twosPositive => 'Positiv: Das Vorzeichenbit ist 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Passt nicht in $bits Bit (Bereich $min bis $max).';
  }

  @override
  String get firstNumber => 'Erste Zahl';

  @override
  String get secondNumber => 'Zweite Zahl';

  @override
  String get shiftPositions => 'Stellen (dezimal)';

  @override
  String remainderLine(Object value) {
    return 'Rest: $value';
  }

  @override
  String get bitwise => 'Bitweise';

  @override
  String copyValue(Object base) {
    return '$base kopieren';
  }

  @override
  String valueCopied(Object base) {
    return '$base kopiert';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   Rest $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Reste von unten nach oben: $digits';
  }

  @override
  String get opAdd => 'Addition';

  @override
  String get opSubtract => 'Subtraktion';

  @override
  String get opMultiply => 'Multiplikation';

  @override
  String get opDivide => 'Ganzzahlige Division';

  @override
  String opBitwise(Object name) {
    return 'Bitweises $name';
  }

  @override
  String get opShiftLeft => 'Nach links schieben';

  @override
  String get opShiftRight => 'Nach rechts schieben';

  @override
  String get historyClearTitle => 'Gesamten Verlauf löschen?';

  @override
  String get cannotUndo => 'Das kann nicht rückgängig gemacht werden.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get clearAll => 'Alles löschen';

  @override
  String get historyEmpty =>
      'Hier erscheinen die Ausdrücke, die du löst. Sie werden automatisch auf deinem Handy gespeichert.';

  @override
  String get learn => 'Lernen';

  @override
  String get logicGates => 'Logikgatter';

  @override
  String get gatesHint =>
      'Tippe auf ein Gatter, um seine Wahrheitstabelle zu sehen.';

  @override
  String get booleanLaws => 'Gesetze der booleschen Algebra';

  @override
  String get lawsHint =>
      'Zu jedem Gesetz gibt es ein Beispiel, das du Schritt für Schritt lösen kannst.';

  @override
  String get notation => 'Akzeptierte Notation';

  @override
  String get tryIt => 'Ausprobieren';

  @override
  String get constants => 'Konstanten';

  @override
  String get gateNotDesc =>
      'Invertiert den Eingang: Aus 1 wird 0 und aus 0 wird 1.';

  @override
  String get gateAndDesc => 'Gibt nur 1 aus, wenn alle Eingänge 1 sind.';

  @override
  String get gateOrDesc => 'Gibt 1 aus, wenn mindestens ein Eingang 1 ist.';

  @override
  String get gateXorDesc => 'Gibt 1 aus, wenn die Eingänge verschieden sind.';

  @override
  String get gateNandDesc =>
      'Negiertes AND. Es ist universell: Damit lässt sich jede Schaltung bauen.';

  @override
  String get gateNorDesc => 'Negiertes OR. Es ist ebenfalls universell.';

  @override
  String get gateXnorDesc =>
      'Negiertes XOR: gibt 1 aus, wenn die Eingänge gleich sind.';

  @override
  String get simulator => 'Simulator';

  @override
  String get replaceBoardTitle => 'Arbeitsfläche ersetzen?';

  @override
  String get replaceBoardBody =>
      'Im Simulator ist eine Schaltung gespeichert. Wenn du die neue lädst, wird sie ersetzt.';

  @override
  String get keep => 'Behalten';

  @override
  String get replace => 'Ersetzen';

  @override
  String get removeConnections => 'Verbindungen entfernen';

  @override
  String get deletePart => 'Bauteil löschen';

  @override
  String get clearBoardTitle => 'Arbeitsfläche leeren?';

  @override
  String get clearBoardBody => 'Alle Bauteile werden entfernt.';

  @override
  String get clear => 'Leeren';

  @override
  String get partSwitch => 'Schalter';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Konstante';

  @override
  String partGate(Object name) {
    return '$name-Gatter';
  }

  @override
  String get howToUse => 'Anleitung';

  @override
  String get howToUseTitle => 'So benutzt du den Simulator';

  @override
  String get howToUseBody =>
      '• Füge Bauteile über die untere Leiste hinzu.\n• Ziehe ein Bauteil, um es zu verschieben.\n• Tippe auf den Ausgang eines Bauteils (rechts) und dann auf einen Eingang (links), um sie zu verbinden.\n• Tippe auf einen verbundenen Eingang, um seinen Draht zu lösen.\n• Tippe auf einen Schalter, um seinen Wert zu ändern.\n• Halte ein Bauteil gedrückt, um seine Eingänge zu ändern oder es zu löschen.\n• Spreize zwei Finger zum Zoomen und ziehe den Hintergrund, um dich zu bewegen.\n\nDie Arbeitsfläche wird automatisch gespeichert.';

  @override
  String get gotIt => 'Verstanden';

  @override
  String get clearBoard => 'Fläche leeren';

  @override
  String get wireHint =>
      'Tippe auf den Eingang, mit dem du den Draht verbinden willst.';

  @override
  String get simulatorEmpty =>
      'Füge über die untere Leiste Schalter, Gatter und eine LED hinzu, um loszulegen.';

  @override
  String addPart(Object name) {
    return '$name hinzufügen';
  }

  @override
  String get share => 'Teilen';

  @override
  String get shareText => 'Als Text teilen';

  @override
  String get shareImage => 'Als Bild teilen';

  @override
  String get shareFooter => 'Gelöst mit BoolLab';

  @override
  String get shareError => 'Teilen fehlgeschlagen.';

  @override
  String get stepsHeading => 'Schritte';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get linkError => 'Der Link konnte nicht geöffnet werden.';
}
