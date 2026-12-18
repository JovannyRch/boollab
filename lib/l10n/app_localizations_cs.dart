// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Řeš logiku\nbez přeskakování kroků.';

  @override
  String get homeIntro =>
      'Napiš výraz a proměň ho ve vysvětlení, ze kterého se opravdu naučíš.';

  @override
  String get expressionLabel => 'Booleovský výraz';

  @override
  String get opNegation => 'Negace';

  @override
  String get opOpenParen => 'Levá závorka';

  @override
  String get opCloseParen => 'Pravá závorka';

  @override
  String get solveStepByStep => 'Vyřešit krok za krokem';

  @override
  String get recent => 'Nedávné';

  @override
  String get tools => 'Nástroje';

  @override
  String get toolsIntro =>
      'Vše, co potřebuješ k procvičování a kontrole příkladů.';

  @override
  String get toolSimplify => 'Zjednodušení výrazů';

  @override
  String get toolSimplifyDesc => 'Zákony krok za krokem, minimální SOP a POS';

  @override
  String get toolKarnaugh => 'Karnaughova mapa';

  @override
  String get toolKarnaughDesc => 'Seskupování a minimalizace 2 až 5 proměnných';

  @override
  String get toolTruthTable => 'Pravdivostní tabulka';

  @override
  String get toolTruthTableDesc =>
      'Více výstupů, ekvivalence a upravitelná tabulka';

  @override
  String get toolCircuits => 'Logické obvody';

  @override
  String get toolCircuitsDesc => 'Běžný, jen NAND nebo jen NOR, se simulací';

  @override
  String get toolSimulator => 'Simulátor obvodů';

  @override
  String get toolSimulatorDesc => 'Sestav obvod z přepínačů, hradel a LED';

  @override
  String get toolNumbers => 'Číselné soustavy';

  @override
  String get toolNumbersDesc =>
      'Dvojková, osmičková, desítková, šestnáctková a operace';

  @override
  String get toolLearn => 'Teorie';

  @override
  String get toolLearnDesc => 'Hradla, zákony a zápis';

  @override
  String get history => 'Historie';

  @override
  String get language => 'Jazyk';

  @override
  String get languageSystem => 'Jazyk systému';

  @override
  String get emptyMapTitle => 'Prázdná mapa';

  @override
  String get emptyMapBody => 'Vyber, kolik proměnných bude mít funkce.';

  @override
  String variablesCount(Object count) {
    return 'Proměnné: $count';
  }

  @override
  String get errorEmptyExpression => 'Napiš výraz.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Maximální počet proměnných: $limit.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Neočekávaný symbol: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Neplatný symbol: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Chybí uzavírací závorka.';

  @override
  String get errorIncompleteExpression => 'Výraz je neúplný.';

  @override
  String get errorMapVariables =>
      'Karnaughova mapa vyžaduje 2 až 5 proměnných.';

  @override
  String get errorInvalidTerms =>
      'Mintermy musí být platné a nesmí se opakovat.';

  @override
  String get errorEmptyNumber => 'Napiš číslo.';

  @override
  String errorInvalidDigit(Object digit) {
    return '„$digit“ není v této soustavě platná číslice.';
  }

  @override
  String get errorBitwiseNegative =>
      'Bitové operace pracují s nezápornými čísly.';

  @override
  String get errorDivisionByZero => 'Nulou dělit nelze.';

  @override
  String get errorShiftTooLarge => 'Posun je příliš velký.';

  @override
  String get errorAtLeastOneExpression => 'Napiš alespoň jeden výraz.';

  @override
  String get solution => 'Řešení';

  @override
  String get copyResult => 'Kopírovat výsledek';

  @override
  String get resultCopied => 'Výsledek zkopírován';

  @override
  String get yourExpression => 'Tvůj výraz';

  @override
  String get minimalSop => 'Minimální součet součinů (SOP)';

  @override
  String get minimalPos => 'Minimální součin součtů (POS)';

  @override
  String get viewCircuit => 'Zobrazit logický obvod';

  @override
  String get lawSimplification => 'Zjednodušení';

  @override
  String get lawsNone =>
      'Výraz už nelze zákony Booleovy algebry dále zjednodušit.';

  @override
  String get lawsIntro =>
      'Každý krok použije jeden zákon a ukáže část, která se mění.';

  @override
  String get tabularMethod => 'Tabulková metoda (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Ověření výsledku pomocí kanonického tvaru a skupin.';

  @override
  String get truthTable => 'Pravdivostní tabulka';

  @override
  String verified(Object result, Object count) {
    return 'Ověřeno: f = $result se shoduje s tvým výrazem ve všech kombinacích ($count).';
  }

  @override
  String get stepOriginal => 'Původní výraz';

  @override
  String get stepEvaluate => 'Vyhodnotit kombinace';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'Tabulka projde všechny kombinace ($count) a ponechá řádky s výstupem $value.';
  }

  @override
  String get stepCanonical => 'Sestavit kanonický tvar';

  @override
  String stepGroup(Object index) {
    return 'Zjednodušit skupinu $index';
  }

  @override
  String get stepMinimal => 'Minimální výsledek';

  @override
  String get stepNoRedundant => 'Nezbývají žádné nadbytečné skupiny.';

  @override
  String stepPosGroup(Object term) {
    return 'Skupina odstraní proměnné, které se mění, a ponechá $term.';
  }

  @override
  String get noteDistributive => 'Distributivita';

  @override
  String get noteComplement => 'Komplement';

  @override
  String get noteIdentity => 'Neutralita';

  @override
  String noteEliminated(Object variables) {
    return '$variables se mění a vyruší se komplementem';
  }

  @override
  String get noteUnique => 'Jiná kombinace není možná.';

  @override
  String get lawConstantNegation => 'Negace konstanty';

  @override
  String get lawAnnulment => 'Agresivita';

  @override
  String get lawIdentity => 'Neutralita';

  @override
  String get lawXorConstant => 'XOR s konstantou';

  @override
  String get lawDoubleNegation => 'Dvojitá negace';

  @override
  String get lawIdempotence => 'Idempotence';

  @override
  String get lawXorSelf => 'XOR se sebou samým';

  @override
  String get lawComplement => 'Komplement';

  @override
  String get lawAbsorption => 'Absorpce';

  @override
  String get lawAdjacency => 'Distributivita a komplement';

  @override
  String get lawConsensus => 'Konsenzus';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'Negace XOR';

  @override
  String get lawXorDefinition => 'Definice XOR';

  @override
  String get lawDistributive => 'Distributivita';

  @override
  String get lawMinimalCover =>
      'Minimální pokrytí (konsenzus / přímé implikanty)';

  @override
  String get lawCommutative => 'Komutativita';

  @override
  String get lawAssociative => 'Asociativita';

  @override
  String get karnaughMap => 'Karnaughova mapa';

  @override
  String get sopOnes => 'SOP · jedničky';

  @override
  String get posZeros => 'POS · nuly';

  @override
  String get grayOrder => 'Grayův kód';

  @override
  String get kmapHint =>
      'Klepnutím na buňku přepínáš 0, 1 a X (libovolná). Protilehlé okraje spolu také sousedí.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Řádky $rows · Sloupce $columns';
  }

  @override
  String get kmapSwipe => 'Posuň a uvidíš všech 32 buněk';

  @override
  String get kmapWrapHint =>
      'Stejná barva na protilehlých okrajích znamená, že skupina pokračuje na druhé straně.';

  @override
  String get kmapGroupsOnes => 'Minimální skupiny jedniček';

  @override
  String get kmapGroupsZeros => 'Minimální skupiny nul';

  @override
  String kmapNoGroups(Object result) {
    return 'Skupiny nejsou potřeba. Zjednodušená funkce je $result.';
  }

  @override
  String get result => 'Výsledek';

  @override
  String kmapCellHint(Object value) {
    return 'Změnit na $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minterm $minterm, $assignment, hodnota $value';
  }

  @override
  String get kmapDontCare => 'X, libovolná hodnota';

  @override
  String kmapCellGroups(Object groups) {
    return 'skupiny $groups';
  }

  @override
  String get logicCircuit => 'Logický obvod';

  @override
  String get circuitCommon => 'Běžný';

  @override
  String get circuitNandOnly => 'Jen NAND';

  @override
  String get circuitNorOnly => 'Jen NOR';

  @override
  String get circuitSimplified => 'Zjednodušený';

  @override
  String get circuitOriginal => 'Původní';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimální součet součinů s AND, OR a NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Kopíruje strukturu výrazu přesně tak, jak je zapsaný.';

  @override
  String get circuitNandDesc =>
      'Tvar NAND–NAND: minimální součet součinů s jediným typem hradla.';

  @override
  String get circuitNorDesc =>
      'Tvar NOR–NOR: minimální součin součtů s jediným typem hradla.';

  @override
  String get circuitZoomHint =>
      'Roztažením prstů přibližuješ. Klepnutím na vstup změníš jeho hodnotu.';

  @override
  String get statGates => 'Hradla';

  @override
  String get statInputs => 'Vstupy';

  @override
  String get statOutput => 'Výstup';

  @override
  String get editInSimulator => 'Upravit v simulátoru';

  @override
  String get inputs => 'Vstupy';

  @override
  String get tabExpressions => 'Výrazy';

  @override
  String get tabEditable => 'Upravitelná tabulka';

  @override
  String outputLabel(Object index) {
    return 'Výstup f$index';
  }

  @override
  String get expression => 'Výraz';

  @override
  String get removeOutput => 'Odebrat výstup';

  @override
  String get addOutput => 'Přidat výstup';

  @override
  String get calculate => 'Vypočítat';

  @override
  String outputsEquivalent(Object count) {
    return 'Všechny výstupy ($count) jsou ekvivalentní: shodují se ve všech řádcích.';
  }

  @override
  String get outputsDiffer =>
      'Výstupy nejsou ekvivalentní. Zvýrazněné řádky ukazují, kde se liší.';

  @override
  String get minimalForms => 'Minimální tvary';

  @override
  String get variables => 'Proměnné';

  @override
  String get editableHint =>
      'Klepnutím na hodnotu f přepínáš 0, 1 a X (libovolná).';

  @override
  String get allZero => 'Vše na 0';

  @override
  String get allOne => 'Vše na 1';

  @override
  String get sopMinimal => 'Minimální SOP';

  @override
  String get posMinimal => 'Minimální POS';

  @override
  String get kmapShort => 'K-mapa';

  @override
  String get circuit => 'Obvod';

  @override
  String get numberSystems => 'Číselné soustavy';

  @override
  String get tabConvert => 'Převod';

  @override
  String get tabOperate => 'Operace';

  @override
  String get baseBinary => 'Dvojková';

  @override
  String get baseOctal => 'Osmičková';

  @override
  String get baseDecimal => 'Desítková';

  @override
  String get baseHex => 'Šestnáctková';

  @override
  String numberIn(Object base) {
    return 'Číslo ($base soustava)';
  }

  @override
  String get procedure => 'Postup';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → desítková (mocniny $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Desítková → $base (dělení $radix)';
  }

  @override
  String get twosComplement => 'Dvojkový doplněk';

  @override
  String bitsCount(Object count) {
    return '$count bitů';
  }

  @override
  String twosNegative(Object value) {
    return 'Bity čísla $value se invertují a přičte se 1.';
  }

  @override
  String get twosPositive => 'Kladné: znaménkový bit je 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Nevejde se do $bits bitů (rozsah $min až $max).';
  }

  @override
  String get firstNumber => 'První číslo';

  @override
  String get secondNumber => 'Druhé číslo';

  @override
  String get shiftPositions => 'Pozice (desítkově)';

  @override
  String remainderLine(Object value) {
    return 'Zbytek: $value';
  }

  @override
  String get bitwise => 'Po bitech';

  @override
  String copyValue(Object base) {
    return 'Kopírovat: $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base: zkopírováno';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   zbytek $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Zbytky odspodu nahoru: $digits';
  }

  @override
  String get opAdd => 'Sčítání';

  @override
  String get opSubtract => 'Odčítání';

  @override
  String get opMultiply => 'Násobení';

  @override
  String get opDivide => 'Celočíselné dělení';

  @override
  String opBitwise(Object name) {
    return 'Bitové $name';
  }

  @override
  String get opShiftLeft => 'Posun doleva';

  @override
  String get opShiftRight => 'Posun doprava';

  @override
  String get historyClearTitle => 'Smazat celou historii?';

  @override
  String get cannotUndo => 'Tuto akci nelze vrátit.';

  @override
  String get cancel => 'Zrušit';

  @override
  String get delete => 'Smazat';

  @override
  String get clearAll => 'Smazat vše';

  @override
  String get historyEmpty =>
      'Zde se zobrazí výrazy, které vyřešíš. Ukládají se automaticky v telefonu.';

  @override
  String get learn => 'Teorie';

  @override
  String get logicGates => 'Logická hradla';

  @override
  String get gatesHint =>
      'Klepnutím na hradlo zobrazíš jeho pravdivostní tabulku.';

  @override
  String get booleanLaws => 'Zákony Booleovy algebry';

  @override
  String get lawsHint =>
      'Každý zákon má příklad, který můžeš vyřešit krok za krokem.';

  @override
  String get notation => 'Podporovaný zápis';

  @override
  String get tryIt => 'Vyzkoušet';

  @override
  String get constants => 'Konstanty';

  @override
  String get gateNotDesc => 'Invertuje vstup: z 1 se stane 0 a z 0 se stane 1.';

  @override
  String get gateAndDesc => 'Dává 1, jen když jsou všechny vstupy 1.';

  @override
  String get gateOrDesc => 'Dává 1, když je alespoň jeden vstup 1.';

  @override
  String get gateXorDesc => 'Dává 1, když se vstupy liší.';

  @override
  String get gateNandDesc =>
      'Negovaný AND. Je univerzální: lze z něj sestavit jakýkoli obvod.';

  @override
  String get gateNorDesc => 'Negovaný OR. Je také univerzální.';

  @override
  String get gateXnorDesc => 'Negovaný XOR: dává 1, když jsou vstupy stejné.';

  @override
  String get simulator => 'Simulátor';

  @override
  String get replaceBoardTitle => 'Nahradit plochu?';

  @override
  String get replaceBoardBody =>
      'V simulátoru je uložený obvod. Když načteš nový, ztratí se.';

  @override
  String get keep => 'Ponechat';

  @override
  String get replace => 'Nahradit';

  @override
  String get removeConnections => 'Odebrat její spoje';

  @override
  String get deletePart => 'Smazat součástku';

  @override
  String get clearBoardTitle => 'Vyprázdnit plochu?';

  @override
  String get clearBoardBody => 'Odeberou se všechny součástky.';

  @override
  String get clear => 'Vyprázdnit';

  @override
  String get partSwitch => 'Přepínač';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Konstanta';

  @override
  String partGate(Object name) {
    return 'Hradlo $name';
  }

  @override
  String get howToUse => 'Jak na to';

  @override
  String get howToUseTitle => 'Jak používat simulátor';

  @override
  String get howToUseBody =>
      '• Součástky přidáš ze spodní lišty.\n• Přetažením součástku přesuneš.\n• Klepni na výstup součástky (vpravo) a pak na vstup (vlevo) a propojíš je.\n• Klepnutím na připojený vstup odpojíš jeho vodič.\n• Klepnutím na přepínač změníš jeho hodnotu.\n• Podržením součástky změníš počet jejích vstupů nebo ji smažeš.\n• Roztažením prstů přibližuješ, tažením pozadí se posouváš.\n\nPlocha se ukládá automaticky.';

  @override
  String get gotIt => 'Rozumím';

  @override
  String get clearBoard => 'Vyprázdnit plochu';

  @override
  String get wireHint => 'Klepni na vstup, ke kterému chceš vodič připojit.';

  @override
  String get simulatorEmpty =>
      'Začni tím, že ze spodní lišty přidáš přepínače, hradla a LED.';

  @override
  String addPart(Object name) {
    return 'Přidat: $name';
  }

  @override
  String get share => 'Sdílet';

  @override
  String get shareText => 'Sdílet jako text';

  @override
  String get shareImage => 'Sdílet jako obrázek';

  @override
  String get shareFooter => 'Vyřešeno v BoolLab';

  @override
  String get shareError => 'Sdílení se nezdařilo.';

  @override
  String get stepsHeading => 'Kroky';

  @override
  String get moreOptions => 'Další možnosti';

  @override
  String get privacyPolicy => 'Zásady ochrany soukromí';

  @override
  String get linkError => 'Odkaz se nepodařilo otevřít.';
}
