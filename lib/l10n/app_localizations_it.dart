// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Risolvi la logica senza\nsaltare i passaggi.';

  @override
  String get homeIntro =>
      'Scrivi un\'espressione e trasformala in una spiegazione che puoi davvero studiare.';

  @override
  String get expressionLabel => 'Espressione booleana';

  @override
  String get opNegation => 'Negazione';

  @override
  String get opOpenParen => 'Apri parentesi';

  @override
  String get opCloseParen => 'Chiudi parentesi';

  @override
  String get solveStepByStep => 'Risolvi passo per passo';

  @override
  String get recent => 'Recenti';

  @override
  String get tools => 'Strumenti';

  @override
  String get toolsIntro =>
      'Tutto ciò che ti serve per esercitarti e verificare i tuoi esercizi.';

  @override
  String get toolSimplify => 'Semplifica espressioni';

  @override
  String get toolSimplifyDesc => 'Leggi passo per passo, SOP e POS minime';

  @override
  String get toolKarnaugh => 'Mappa di Karnaugh';

  @override
  String get toolKarnaughDesc => 'Raggruppa e minimizza da 2 a 5 variabili';

  @override
  String get toolTruthTable => 'Tabella di verità';

  @override
  String get toolTruthTableDesc =>
      'Più uscite, equivalenza e tabella modificabile';

  @override
  String get toolCircuits => 'Circuiti logici';

  @override
  String get toolCircuitsDesc =>
      'Standard, solo NAND o solo NOR, con simulazione';

  @override
  String get toolSimulator => 'Simulatore di circuiti';

  @override
  String get toolSimulatorDesc =>
      'Costruisci il tuo circuito con interruttori, porte e LED';

  @override
  String get toolNumbers => 'Sistemi di numerazione';

  @override
  String get toolNumbersDesc =>
      'Binario, ottale, decimale, esadecimale e operazioni';

  @override
  String get toolLearn => 'Impara';

  @override
  String get toolLearnDesc => 'Porte, leggi e notazione';

  @override
  String get history => 'Cronologia';

  @override
  String get language => 'Lingua';

  @override
  String get languageSystem => 'Lingua di sistema';

  @override
  String get emptyMapTitle => 'Crea una mappa vuota';

  @override
  String get emptyMapBody => 'Scegli quante variabili avrà la funzione.';

  @override
  String variablesCount(Object count) {
    return '$count variabili';
  }

  @override
  String get errorEmptyExpression => 'Scrivi un\'espressione.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Sono supportate fino a $limit variabili.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Simbolo inatteso: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Simbolo non valido: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Manca la chiusura di una parentesi.';

  @override
  String get errorIncompleteExpression => 'L\'espressione è incompleta.';

  @override
  String get errorMapVariables =>
      'La mappa di Karnaugh richiede da 2 a 5 variabili.';

  @override
  String get errorInvalidTerms =>
      'I mintermini devono essere validi e non ripetuti.';

  @override
  String get errorEmptyNumber => 'Scrivi un numero.';

  @override
  String errorInvalidDigit(Object digit) {
    return '“$digit” non è una cifra valida in questa base.';
  }

  @override
  String get errorBitwiseNegative =>
      'Le operazioni bit a bit usano numeri non negativi.';

  @override
  String get errorDivisionByZero => 'Non si può dividere per zero.';

  @override
  String get errorShiftTooLarge => 'Scorrimento troppo grande.';

  @override
  String get errorAtLeastOneExpression => 'Scrivi almeno un\'espressione.';

  @override
  String get solution => 'Soluzione';

  @override
  String get copyResult => 'Copia risultato';

  @override
  String get resultCopied => 'Risultato copiato';

  @override
  String get yourExpression => 'La tua espressione';

  @override
  String get minimalSop => 'Somma di prodotti minima (SOP)';

  @override
  String get minimalPos => 'Prodotto di somme minimo (POS)';

  @override
  String get viewCircuit => 'Vedi il circuito logico';

  @override
  String get lawSimplification => 'Semplificazione';

  @override
  String get lawsNone =>
      'L\'espressione non si può semplificare ulteriormente con le leggi dell\'algebra di Boole.';

  @override
  String get lawsIntro =>
      'Ogni passaggio applica una legge e mostra la parte che cambia.';

  @override
  String get tabularMethod => 'Metodo tabellare (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Verifica il risultato con la forma canonica e i gruppi.';

  @override
  String get truthTable => 'Tabella di verità';

  @override
  String verified(Object result, Object count) {
    return 'Verificato: f = $result coincide con la tua espressione in tutte le $count combinazioni.';
  }

  @override
  String get stepOriginal => 'Espressione originale';

  @override
  String get stepEvaluate => 'Valuta le combinazioni';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'La tabella prova $count combinazioni e conserva le righe la cui uscita è $value.';
  }

  @override
  String get stepCanonical => 'Costruisci la forma canonica';

  @override
  String stepGroup(Object index) {
    return 'Semplifica il gruppo $index';
  }

  @override
  String get stepMinimal => 'Risultato minimo';

  @override
  String get stepNoRedundant => 'Non restano gruppi ridondanti.';

  @override
  String stepPosGroup(Object term) {
    return 'Il gruppo elimina le variabili che cambiano e conserva $term.';
  }

  @override
  String get noteDistributive => 'Distributiva';

  @override
  String get noteComplement => 'Complemento';

  @override
  String get noteIdentity => 'Identità';

  @override
  String noteEliminated(Object variables) {
    return '$variables cambiano e si eliminano per complemento';
  }

  @override
  String get noteUnique => 'Nessun\'altra combinazione possibile.';

  @override
  String get lawConstantNegation => 'Negazione di costante';

  @override
  String get lawAnnulment => 'Annullamento';

  @override
  String get lawIdentity => 'Identità';

  @override
  String get lawXorConstant => 'XOR con costante';

  @override
  String get lawDoubleNegation => 'Doppia negazione';

  @override
  String get lawIdempotence => 'Idempotenza';

  @override
  String get lawXorSelf => 'XOR con se stesso';

  @override
  String get lawComplement => 'Complemento';

  @override
  String get lawAbsorption => 'Assorbimento';

  @override
  String get lawAdjacency => 'Distributiva e complemento';

  @override
  String get lawConsensus => 'Consenso';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'Negazione di XOR';

  @override
  String get lawXorDefinition => 'Definizione di XOR';

  @override
  String get lawDistributive => 'Distributiva';

  @override
  String get lawMinimalCover =>
      'Copertura minima (consenso / implicanti primi)';

  @override
  String get lawCommutative => 'Commutativa';

  @override
  String get lawAssociative => 'Associativa';

  @override
  String get karnaughMap => 'Mappa di Karnaugh';

  @override
  String get sopOnes => 'SOP · uni';

  @override
  String get posZeros => 'POS · zeri';

  @override
  String get grayOrder => 'Ordine Gray';

  @override
  String get kmapHint =>
      'Tocca una cella per alternare 0, 1 e X (indifferente). Anche i bordi opposti sono adiacenti.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Righe $rows · Colonne $columns';
  }

  @override
  String get kmapSwipe => 'Scorri per vedere tutte le 32 celle';

  @override
  String get kmapWrapHint =>
      'Lo stesso colore su bordi opposti indica che il gruppo continua dall\'altro lato.';

  @override
  String get kmapGroupsOnes => 'Gruppi minimi di uni';

  @override
  String get kmapGroupsZeros => 'Gruppi minimi di zeri';

  @override
  String kmapNoGroups(Object result) {
    return 'Non servono gruppi. La funzione semplificata è $result.';
  }

  @override
  String get result => 'Risultato';

  @override
  String kmapCellHint(Object value) {
    return 'Cambia in $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Mintermine $minterm, $assignment, valore $value';
  }

  @override
  String get kmapDontCare => 'X, indifferente';

  @override
  String kmapCellGroups(Object groups) {
    return 'gruppi $groups';
  }

  @override
  String get logicCircuit => 'Circuito logico';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'Solo NAND';

  @override
  String get circuitNorOnly => 'Solo NOR';

  @override
  String get circuitSimplified => 'Semplificato';

  @override
  String get circuitOriginal => 'Originale';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Somma di prodotti minima con AND, OR e NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Segue la struttura dell\'espressione così come l\'hai scritta.';

  @override
  String get circuitNandDesc =>
      'Forma NAND–NAND: la somma di prodotti minima con un solo tipo di porta.';

  @override
  String get circuitNorDesc =>
      'Forma NOR–NOR: il prodotto di somme minimo con un solo tipo di porta.';

  @override
  String get circuitZoomHint =>
      'Pizzica per lo zoom. Tocca un ingresso per cambiarne il valore.';

  @override
  String get statGates => 'Porte';

  @override
  String get statInputs => 'Ingressi';

  @override
  String get statOutput => 'Uscita';

  @override
  String get editInSimulator => 'Modifica nel simulatore';

  @override
  String get inputs => 'Ingressi';

  @override
  String get tabExpressions => 'Espressioni';

  @override
  String get tabEditable => 'Tabella modificabile';

  @override
  String outputLabel(Object index) {
    return 'Uscita f$index';
  }

  @override
  String get expression => 'Espressione';

  @override
  String get removeOutput => 'Rimuovi uscita';

  @override
  String get addOutput => 'Aggiungi uscita';

  @override
  String get calculate => 'Calcola';

  @override
  String outputsEquivalent(Object count) {
    return 'Le $count uscite sono equivalenti: coincidono in ogni riga.';
  }

  @override
  String get outputsDiffer =>
      'Le uscite non sono equivalenti. Le righe evidenziate sono quelle in cui differiscono.';

  @override
  String get minimalForms => 'Forme minime';

  @override
  String get variables => 'Variabili';

  @override
  String get editableHint =>
      'Tocca un valore di f per alternare 0, 1 e X (indifferente).';

  @override
  String get allZero => 'Tutto a 0';

  @override
  String get allOne => 'Tutto a 1';

  @override
  String get sopMinimal => 'SOP minima';

  @override
  String get posMinimal => 'POS minima';

  @override
  String get kmapShort => 'Mappa K';

  @override
  String get circuit => 'Circuito';

  @override
  String get numberSystems => 'Sistemi di numerazione';

  @override
  String get tabConvert => 'Converti';

  @override
  String get tabOperate => 'Calcola';

  @override
  String get baseBinary => 'Binario';

  @override
  String get baseOctal => 'Ottale';

  @override
  String get baseDecimal => 'Decimale';

  @override
  String get baseHex => 'Esadecimale';

  @override
  String numberIn(Object base) {
    return 'Numero in $base';
  }

  @override
  String get procedure => 'Procedimento';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → decimale (potenze di $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Decimale → $base (divisioni per $radix)';
  }

  @override
  String get twosComplement => 'Complemento a due';

  @override
  String bitsCount(Object count) {
    return '$count bit';
  }

  @override
  String twosNegative(Object value) {
    return 'Si invertono i bit di $value e si somma 1.';
  }

  @override
  String get twosPositive => 'Positivo: il bit di segno è 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Non sta in $bits bit (intervallo da $min a $max).';
  }

  @override
  String get firstNumber => 'Primo numero';

  @override
  String get secondNumber => 'Secondo numero';

  @override
  String get shiftPositions => 'Posizioni (decimale)';

  @override
  String remainderLine(Object value) {
    return 'Resto: $value';
  }

  @override
  String get bitwise => 'Bit a bit';

  @override
  String copyValue(Object base) {
    return 'Copia $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base copiato';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   resto $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Resti dal basso verso l\'alto: $digits';
  }

  @override
  String get opAdd => 'Addizione';

  @override
  String get opSubtract => 'Sottrazione';

  @override
  String get opMultiply => 'Moltiplicazione';

  @override
  String get opDivide => 'Divisione intera';

  @override
  String opBitwise(Object name) {
    return '$name bit a bit';
  }

  @override
  String get opShiftLeft => 'Scorrimento a sinistra';

  @override
  String get opShiftRight => 'Scorrimento a destra';

  @override
  String get historyClearTitle => 'Cancellare tutta la cronologia?';

  @override
  String get cannotUndo => 'Questa azione non si può annullare.';

  @override
  String get cancel => 'Annulla';

  @override
  String get delete => 'Elimina';

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String get historyEmpty =>
      'Qui compariranno le espressioni che risolvi. Vengono salvate automaticamente sul tuo telefono.';

  @override
  String get learn => 'Impara';

  @override
  String get logicGates => 'Porte logiche';

  @override
  String get gatesHint =>
      'Tocca una porta per vedere la sua tabella di verità.';

  @override
  String get booleanLaws => 'Leggi dell\'algebra di Boole';

  @override
  String get lawsHint =>
      'Ogni legge ha un esempio che puoi risolvere passo per passo.';

  @override
  String get notation => 'Notazione accettata';

  @override
  String get tryIt => 'Prova';

  @override
  String get constants => 'Costanti';

  @override
  String get gateNotDesc => 'Inverte l\'ingresso: 1 diventa 0 e 0 diventa 1.';

  @override
  String get gateAndDesc => 'Vale 1 solo se tutti i suoi ingressi valgono 1.';

  @override
  String get gateOrDesc => 'Vale 1 se almeno un ingresso vale 1.';

  @override
  String get gateXorDesc => 'Vale 1 quando gli ingressi sono diversi.';

  @override
  String get gateNandDesc =>
      'AND negata. È universale: con essa si può costruire qualsiasi circuito.';

  @override
  String get gateNorDesc => 'OR negata. Anche questa è universale.';

  @override
  String get gateXnorDesc =>
      'XOR negata: vale 1 quando gli ingressi sono uguali.';

  @override
  String get simulator => 'Simulatore';

  @override
  String get replaceBoardTitle => 'Sostituire la scheda?';

  @override
  String get replaceBoardBody =>
      'Il simulatore ha un circuito salvato. Se carichi quello nuovo, verrà sostituito.';

  @override
  String get keep => 'Mantieni';

  @override
  String get replace => 'Sostituisci';

  @override
  String get removeConnections => 'Rimuovi i collegamenti';

  @override
  String get deletePart => 'Elimina componente';

  @override
  String get clearBoardTitle => 'Svuotare la scheda?';

  @override
  String get clearBoardBody => 'Tutti i componenti verranno rimossi.';

  @override
  String get clear => 'Svuota';

  @override
  String get partSwitch => 'Interruttore';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Costante';

  @override
  String partGate(Object name) {
    return 'Porta $name';
  }

  @override
  String get howToUse => 'Come si usa';

  @override
  String get howToUseTitle => 'Come usare il simulatore';

  @override
  String get howToUseBody =>
      '• Aggiungi componenti dalla barra in basso.\n• Trascina un componente per spostarlo.\n• Tocca l\'uscita di un componente (destra) e poi un ingresso (sinistra) per collegarli.\n• Tocca un ingresso collegato per staccarne il filo.\n• Tocca un interruttore per cambiarne il valore.\n• Tieni premuto un componente per cambiarne gli ingressi o eliminarlo.\n• Pizzica per lo zoom e trascina lo sfondo per spostarti.\n\nLa scheda viene salvata automaticamente.';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get clearBoard => 'Svuota scheda';

  @override
  String get wireHint => 'Tocca l\'ingresso a cui vuoi collegare il filo.';

  @override
  String get simulatorEmpty =>
      'Aggiungi interruttori, porte e un LED dalla barra in basso per iniziare.';

  @override
  String addPart(Object name) {
    return 'Aggiungi $name';
  }

  @override
  String get share => 'Condividi';

  @override
  String get shareText => 'Condividi come testo';

  @override
  String get shareImage => 'Condividi come immagine';

  @override
  String get shareFooter => 'Risolto con BoolLab';

  @override
  String get shareError => 'Impossibile condividere.';

  @override
  String get stepsHeading => 'Passaggi';

  @override
  String get moreOptions => 'Altre opzioni';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get linkError => 'Impossibile aprire il link.';
}
