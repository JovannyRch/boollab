// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Rieš logiku\nbez preskakovania krokov.';

  @override
  String get homeIntro =>
      'Napíš výraz a premeň ho na vysvetlenie, z ktorého sa naozaj naučíš.';

  @override
  String get expressionLabel => 'Booleovský výraz';

  @override
  String get opNegation => 'Negácia';

  @override
  String get opOpenParen => 'Ľavá zátvorka';

  @override
  String get opCloseParen => 'Pravá zátvorka';

  @override
  String get solveStepByStep => 'Vyriešiť krok za krokom';

  @override
  String get recent => 'Nedávne';

  @override
  String get tools => 'Nástroje';

  @override
  String get toolsIntro =>
      'Všetko, čo potrebuješ na precvičovanie a kontrolu príkladov.';

  @override
  String get toolSimplify => 'Zjednodušenie výrazov';

  @override
  String get toolSimplifyDesc => 'Zákony krok za krokom, minimálne SOP a POS';

  @override
  String get toolKarnaugh => 'Karnaughova mapa';

  @override
  String get toolKarnaughDesc =>
      'Zoskupovanie a minimalizácia 2 až 5 premenných';

  @override
  String get toolTruthTable => 'Pravdivostná tabuľka';

  @override
  String get toolTruthTableDesc =>
      'Viac výstupov, ekvivalencia a upraviteľná tabuľka';

  @override
  String get toolCircuits => 'Logické obvody';

  @override
  String get toolCircuitsDesc => 'Bežný, len NAND alebo len NOR, so simuláciou';

  @override
  String get toolSimulator => 'Simulátor obvodov';

  @override
  String get toolSimulatorDesc => 'Zostav obvod z prepínačov, hradiel a LED';

  @override
  String get toolNumbers => 'Číselné sústavy';

  @override
  String get toolNumbersDesc =>
      'Dvojková, osmičková, desiatková, šestnástková a operácie';

  @override
  String get toolLearn => 'Teória';

  @override
  String get toolLearnDesc => 'Hradlá, zákony a zápis';

  @override
  String get history => 'História';

  @override
  String get language => 'Jazyk';

  @override
  String get languageSystem => 'Jazyk systému';

  @override
  String get emptyMapTitle => 'Prázdna mapa';

  @override
  String get emptyMapBody => 'Vyber, koľko premenných bude mať funkcia.';

  @override
  String variablesCount(Object count) {
    return 'Premenné: $count';
  }

  @override
  String get errorEmptyExpression => 'Napíš výraz.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Maximálny počet premenných: $limit.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Neočakávaný symbol: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Neplatný symbol: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Chýba uzatváracia zátvorka.';

  @override
  String get errorIncompleteExpression => 'Výraz je neúplný.';

  @override
  String get errorMapVariables =>
      'Karnaughova mapa vyžaduje 2 až 5 premenných.';

  @override
  String get errorInvalidTerms =>
      'Mintermy musia byť platné a nesmú sa opakovať.';

  @override
  String get errorEmptyNumber => 'Napíš číslo.';

  @override
  String errorInvalidDigit(Object digit) {
    return '„$digit“ nie je v tejto sústave platná číslica.';
  }

  @override
  String get errorBitwiseNegative =>
      'Bitové operácie pracujú s nezápornými číslami.';

  @override
  String get errorDivisionByZero => 'Nulou sa deliť nedá.';

  @override
  String get errorShiftTooLarge => 'Posun je príliš veľký.';

  @override
  String get errorAtLeastOneExpression => 'Napíš aspoň jeden výraz.';

  @override
  String get solution => 'Riešenie';

  @override
  String get copyResult => 'Kopírovať výsledok';

  @override
  String get resultCopied => 'Výsledok skopírovaný';

  @override
  String get yourExpression => 'Tvoj výraz';

  @override
  String get minimalSop => 'Minimálny súčet súčinov (SOP)';

  @override
  String get minimalPos => 'Minimálny súčin súčtov (POS)';

  @override
  String get viewCircuit => 'Zobraziť logický obvod';

  @override
  String get lawSimplification => 'Zjednodušenie';

  @override
  String get lawsNone =>
      'Výraz sa už nedá zákonmi Booleovej algebry ďalej zjednodušiť.';

  @override
  String get lawsIntro =>
      'Každý krok použije jeden zákon a ukáže časť, ktorá sa mení.';

  @override
  String get tabularMethod => 'Tabuľková metóda (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Overenie výsledku pomocou kanonického tvaru a skupín.';

  @override
  String get truthTable => 'Pravdivostná tabuľka';

  @override
  String verified(Object result, Object count) {
    return 'Overené: f = $result sa zhoduje s tvojím výrazom vo všetkých kombináciách ($count).';
  }

  @override
  String get stepOriginal => 'Pôvodný výraz';

  @override
  String get stepEvaluate => 'Vyhodnotiť kombinácie';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'Tabuľka prejde všetky kombinácie ($count) a ponechá riadky s výstupom $value.';
  }

  @override
  String get stepCanonical => 'Zostaviť kanonický tvar';

  @override
  String stepGroup(Object index) {
    return 'Zjednodušiť skupinu $index';
  }

  @override
  String get stepMinimal => 'Minimálny výsledok';

  @override
  String get stepNoRedundant => 'Nezostávajú žiadne nadbytočné skupiny.';

  @override
  String stepPosGroup(Object term) {
    return 'Skupina odstráni premenné, ktoré sa menia, a ponechá $term.';
  }

  @override
  String get noteDistributive => 'Distributívnosť';

  @override
  String get noteComplement => 'Komplement';

  @override
  String get noteIdentity => 'Neutralita';

  @override
  String noteEliminated(Object variables) {
    return '$variables sa menia a vyrušia sa komplementom';
  }

  @override
  String get noteUnique => 'Iná kombinácia nie je možná.';

  @override
  String get lawConstantNegation => 'Negácia konštanty';

  @override
  String get lawAnnulment => 'Agresivita';

  @override
  String get lawIdentity => 'Neutralita';

  @override
  String get lawXorConstant => 'XOR s konštantou';

  @override
  String get lawDoubleNegation => 'Dvojitá negácia';

  @override
  String get lawIdempotence => 'Idempotencia';

  @override
  String get lawXorSelf => 'XOR so sebou samým';

  @override
  String get lawComplement => 'Komplement';

  @override
  String get lawAbsorption => 'Absorpcia';

  @override
  String get lawAdjacency => 'Distributívnosť a komplement';

  @override
  String get lawConsensus => 'Konsenzus';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'Negácia XOR';

  @override
  String get lawXorDefinition => 'Definícia XOR';

  @override
  String get lawDistributive => 'Distributívnosť';

  @override
  String get lawMinimalCover =>
      'Minimálne pokrytie (konsenzus / priame implikanty)';

  @override
  String get lawCommutative => 'Komutatívnosť';

  @override
  String get lawAssociative => 'Asociatívnosť';

  @override
  String get karnaughMap => 'Karnaughova mapa';

  @override
  String get sopOnes => 'SOP · jednotky';

  @override
  String get posZeros => 'POS · nuly';

  @override
  String get grayOrder => 'Grayov kód';

  @override
  String get kmapHint =>
      'Ťuknutím na bunku prepínaš 0, 1 a X (ľubovoľná). Protiľahlé okraje tiež susedia.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Riadky $rows · Stĺpce $columns';
  }

  @override
  String get kmapSwipe => 'Posuň a uvidíš všetkých 32 buniek';

  @override
  String get kmapWrapHint =>
      'Rovnaká farba na protiľahlých okrajoch znamená, že skupina pokračuje na druhej strane.';

  @override
  String get kmapGroupsOnes => 'Minimálne skupiny jednotiek';

  @override
  String get kmapGroupsZeros => 'Minimálne skupiny núl';

  @override
  String kmapNoGroups(Object result) {
    return 'Skupiny nie sú potrebné. Zjednodušená funkcia je $result.';
  }

  @override
  String get result => 'Výsledok';

  @override
  String kmapCellHint(Object value) {
    return 'Zmeniť na $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minterm $minterm, $assignment, hodnota $value';
  }

  @override
  String get kmapDontCare => 'X, ľubovoľná hodnota';

  @override
  String kmapCellGroups(Object groups) {
    return 'skupiny $groups';
  }

  @override
  String get logicCircuit => 'Logický obvod';

  @override
  String get circuitCommon => 'Bežný';

  @override
  String get circuitNandOnly => 'Len NAND';

  @override
  String get circuitNorOnly => 'Len NOR';

  @override
  String get circuitSimplified => 'Zjednodušený';

  @override
  String get circuitOriginal => 'Pôvodný';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimálny súčet súčinov s AND, OR a NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Kopíruje štruktúru výrazu presne tak, ako je zapísaný.';

  @override
  String get circuitNandDesc =>
      'Tvar NAND–NAND: minimálny súčet súčinov s jediným typom hradla.';

  @override
  String get circuitNorDesc =>
      'Tvar NOR–NOR: minimálny súčin súčtov s jediným typom hradla.';

  @override
  String get circuitZoomHint =>
      'Roztiahnutím prstov priblížiš. Ťuknutím na vstup zmeníš jeho hodnotu.';

  @override
  String get statGates => 'Hradlá';

  @override
  String get statInputs => 'Vstupy';

  @override
  String get statOutput => 'Výstup';

  @override
  String get editInSimulator => 'Upraviť v simulátore';

  @override
  String get inputs => 'Vstupy';

  @override
  String get tabExpressions => 'Výrazy';

  @override
  String get tabEditable => 'Upraviteľná tabuľka';

  @override
  String outputLabel(Object index) {
    return 'Výstup f$index';
  }

  @override
  String get expression => 'Výraz';

  @override
  String get removeOutput => 'Odobrať výstup';

  @override
  String get addOutput => 'Pridať výstup';

  @override
  String get calculate => 'Vypočítať';

  @override
  String outputsEquivalent(Object count) {
    return 'Všetky výstupy ($count) sú ekvivalentné: zhodujú sa vo všetkých riadkoch.';
  }

  @override
  String get outputsDiffer =>
      'Výstupy nie sú ekvivalentné. Zvýraznené riadky ukazujú, kde sa líšia.';

  @override
  String get minimalForms => 'Minimálne tvary';

  @override
  String get variables => 'Premenné';

  @override
  String get editableHint =>
      'Ťuknutím na hodnotu f prepínaš 0, 1 a X (ľubovoľná).';

  @override
  String get allZero => 'Všetko na 0';

  @override
  String get allOne => 'Všetko na 1';

  @override
  String get sopMinimal => 'Minimálne SOP';

  @override
  String get posMinimal => 'Minimálne POS';

  @override
  String get kmapShort => 'K-mapa';

  @override
  String get circuit => 'Obvod';

  @override
  String get numberSystems => 'Číselné sústavy';

  @override
  String get tabConvert => 'Prevod';

  @override
  String get tabOperate => 'Operácie';

  @override
  String get baseBinary => 'Dvojková';

  @override
  String get baseOctal => 'Osmičková';

  @override
  String get baseDecimal => 'Desiatková';

  @override
  String get baseHex => 'Šestnástková';

  @override
  String numberIn(Object base) {
    return 'Číslo ($base sústava)';
  }

  @override
  String get procedure => 'Postup';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → desiatková (mocniny $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Desiatková → $base (delenie $radix)';
  }

  @override
  String get twosComplement => 'Dvojkový doplnok';

  @override
  String bitsCount(Object count) {
    return '$count bitov';
  }

  @override
  String twosNegative(Object value) {
    return 'Bity čísla $value sa invertujú a pripočíta sa 1.';
  }

  @override
  String get twosPositive => 'Kladné: znamienkový bit je 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Nezmestí sa do $bits bitov (rozsah $min až $max).';
  }

  @override
  String get firstNumber => 'Prvé číslo';

  @override
  String get secondNumber => 'Druhé číslo';

  @override
  String get shiftPositions => 'Pozície (desiatkovo)';

  @override
  String remainderLine(Object value) {
    return 'Zvyšok: $value';
  }

  @override
  String get bitwise => 'Po bitoch';

  @override
  String copyValue(Object base) {
    return 'Kopírovať: $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base: skopírované';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   zvyšok $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Zvyšky zdola nahor: $digits';
  }

  @override
  String get opAdd => 'Sčítanie';

  @override
  String get opSubtract => 'Odčítanie';

  @override
  String get opMultiply => 'Násobenie';

  @override
  String get opDivide => 'Celočíselné delenie';

  @override
  String opBitwise(Object name) {
    return 'Bitové $name';
  }

  @override
  String get opShiftLeft => 'Posun doľava';

  @override
  String get opShiftRight => 'Posun doprava';

  @override
  String get historyClearTitle => 'Vymazať celú históriu?';

  @override
  String get cannotUndo => 'Túto akciu nemožno vrátiť.';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get delete => 'Vymazať';

  @override
  String get clearAll => 'Vymazať všetko';

  @override
  String get historyEmpty =>
      'Tu sa zobrazia výrazy, ktoré vyriešiš. Ukladajú sa automaticky v telefóne.';

  @override
  String get learn => 'Teória';

  @override
  String get logicGates => 'Logické hradlá';

  @override
  String get gatesHint =>
      'Ťuknutím na hradlo zobrazíš jeho pravdivostnú tabuľku.';

  @override
  String get booleanLaws => 'Zákony Booleovej algebry';

  @override
  String get lawsHint =>
      'Každý zákon má príklad, ktorý môžeš vyriešiť krok za krokom.';

  @override
  String get notation => 'Podporovaný zápis';

  @override
  String get tryIt => 'Vyskúšať';

  @override
  String get constants => 'Konštanty';

  @override
  String get gateNotDesc => 'Invertuje vstup: z 1 sa stane 0 a z 0 sa stane 1.';

  @override
  String get gateAndDesc => 'Dáva 1, len ak sú všetky vstupy 1.';

  @override
  String get gateOrDesc => 'Dáva 1, ak je aspoň jeden vstup 1.';

  @override
  String get gateXorDesc => 'Dáva 1, keď sa vstupy líšia.';

  @override
  String get gateNandDesc =>
      'Negovaný AND. Je univerzálny: dá sa z neho zostaviť akýkoľvek obvod.';

  @override
  String get gateNorDesc => 'Negovaný OR. Je tiež univerzálny.';

  @override
  String get gateXnorDesc => 'Negovaný XOR: dáva 1, keď sú vstupy rovnaké.';

  @override
  String get simulator => 'Simulátor';

  @override
  String get replaceBoardTitle => 'Nahradiť plochu?';

  @override
  String get replaceBoardBody =>
      'V simulátore je uložený obvod. Ak načítaš nový, stratí sa.';

  @override
  String get keep => 'Ponechať';

  @override
  String get replace => 'Nahradiť';

  @override
  String get removeConnections => 'Odobrať jej spoje';

  @override
  String get deletePart => 'Vymazať súčiastku';

  @override
  String get clearBoardTitle => 'Vyprázdniť plochu?';

  @override
  String get clearBoardBody => 'Odstránia sa všetky súčiastky.';

  @override
  String get clear => 'Vyprázdniť';

  @override
  String get partSwitch => 'Prepínač';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Konštanta';

  @override
  String partGate(Object name) {
    return 'Hradlo $name';
  }

  @override
  String get howToUse => 'Ako na to';

  @override
  String get howToUseTitle => 'Ako používať simulátor';

  @override
  String get howToUseBody =>
      '• Súčiastky pridáš zo spodnej lišty.\n• Potiahnutím súčiastku presunieš.\n• Ťukni na výstup súčiastky (vpravo) a potom na vstup (vľavo) a prepojíš ich.\n• Ťuknutím na pripojený vstup odpojíš jeho vodič.\n• Ťuknutím na prepínač zmeníš jeho hodnotu.\n• Podržaním súčiastky zmeníš počet jej vstupov alebo ju vymažeš.\n• Roztiahnutím prstov priblížiš, potiahnutím pozadia sa posúvaš.\n\nPlocha sa ukladá automaticky.';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get clearBoard => 'Vyprázdniť plochu';

  @override
  String get wireHint => 'Ťukni na vstup, ku ktorému chceš pripojiť vodič.';

  @override
  String get simulatorEmpty =>
      'Začni tým, že zo spodnej lišty pridáš prepínače, hradlá a LED.';

  @override
  String addPart(Object name) {
    return 'Pridať: $name';
  }

  @override
  String get share => 'Zdieľať';

  @override
  String get shareText => 'Zdieľať ako text';

  @override
  String get shareImage => 'Zdieľať ako obrázok';

  @override
  String get shareFooter => 'Vyriešené v BoolLab';

  @override
  String get shareError => 'Zdieľanie zlyhalo.';

  @override
  String get stepsHeading => 'Kroky';

  @override
  String get moreOptions => 'Ďalšie možnosti';

  @override
  String get privacyPolicy => 'Zásady ochrany súkromia';

  @override
  String get linkError => 'Odkaz sa nepodarilo otvoriť.';
}
