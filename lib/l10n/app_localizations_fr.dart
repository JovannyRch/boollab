// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Résous la logique sans\nsauter d\'étapes.';

  @override
  String get homeIntro =>
      'Saisis une expression et transforme-la en une explication que tu peux vraiment étudier.';

  @override
  String get expressionLabel => 'Expression booléenne';

  @override
  String get opNegation => 'Négation';

  @override
  String get opOpenParen => 'Ouvrir la parenthèse';

  @override
  String get opCloseParen => 'Fermer la parenthèse';

  @override
  String get solveStepByStep => 'Résoudre étape par étape';

  @override
  String get recent => 'Récents';

  @override
  String get tools => 'Outils';

  @override
  String get toolsIntro =>
      'Tout ce qu\'il te faut pour t\'entraîner et vérifier tes exercices.';

  @override
  String get toolSimplify => 'Simplifier des expressions';

  @override
  String get toolSimplifyDesc => 'Lois étape par étape, SOP et POS minimales';

  @override
  String get toolKarnaugh => 'Tableau de Karnaugh';

  @override
  String get toolKarnaughDesc => 'Regroupe et minimise de 2 à 5 variables';

  @override
  String get toolTruthTable => 'Table de vérité';

  @override
  String get toolTruthTableDesc =>
      'Plusieurs sorties, équivalence et table modifiable';

  @override
  String get toolCircuits => 'Circuits logiques';

  @override
  String get toolCircuitsDesc =>
      'Standard, NAND seul ou NOR seul, avec simulation';

  @override
  String get toolSimulator => 'Simulateur de circuits';

  @override
  String get toolSimulatorDesc =>
      'Monte ton circuit avec interrupteurs, portes et LED';

  @override
  String get toolNumbers => 'Systèmes de numération';

  @override
  String get toolNumbersDesc =>
      'Binaire, octal, décimal, hexadécimal et opérations';

  @override
  String get toolLearn => 'Apprendre';

  @override
  String get toolLearnDesc => 'Portes, lois et notation';

  @override
  String get history => 'Historique';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get emptyMapTitle => 'Créer un tableau vide';

  @override
  String get emptyMapBody => 'Choisis le nombre de variables de la fonction.';

  @override
  String variablesCount(Object count) {
    return '$count variables';
  }

  @override
  String get errorEmptyExpression => 'Saisis une expression.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Jusqu\'à $limit variables maximum.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Symbole inattendu : $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Symbole non valide : $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Une parenthèse n\'est pas fermée.';

  @override
  String get errorIncompleteExpression => 'L\'expression est incomplète.';

  @override
  String get errorMapVariables =>
      'Le tableau de Karnaugh nécessite de 2 à 5 variables.';

  @override
  String get errorInvalidTerms =>
      'Les mintermes doivent être valides et sans doublons.';

  @override
  String get errorEmptyNumber => 'Saisis un nombre.';

  @override
  String errorInvalidDigit(Object digit) {
    return '« $digit » n\'est pas un chiffre valide dans cette base.';
  }

  @override
  String get errorBitwiseNegative =>
      'Les opérations bit à bit utilisent des nombres non négatifs.';

  @override
  String get errorDivisionByZero => 'Impossible de diviser par zéro.';

  @override
  String get errorShiftTooLarge => 'Décalage trop grand.';

  @override
  String get errorAtLeastOneExpression => 'Saisis au moins une expression.';

  @override
  String get solution => 'Solution';

  @override
  String get copyResult => 'Copier le résultat';

  @override
  String get resultCopied => 'Résultat copié';

  @override
  String get yourExpression => 'Ton expression';

  @override
  String get minimalSop => 'Somme de produits minimale (SOP)';

  @override
  String get minimalPos => 'Produit de sommes minimal (POS)';

  @override
  String get viewCircuit => 'Voir le circuit logique';

  @override
  String get lawSimplification => 'Simplification';

  @override
  String get lawsNone =>
      'L\'expression ne peut plus être simplifiée avec les lois de l\'algèbre de Boole.';

  @override
  String get lawsIntro =>
      'Chaque étape applique une loi et montre la partie qui change.';

  @override
  String get tabularMethod => 'Méthode tabulaire (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Vérifie le résultat avec la forme canonique et les groupes.';

  @override
  String get truthTable => 'Table de vérité';

  @override
  String verified(Object result, Object count) {
    return 'Vérifié : f = $result coïncide avec ton expression sur les $count combinaisons.';
  }

  @override
  String get stepOriginal => 'Expression d\'origine';

  @override
  String get stepEvaluate => 'Évaluer les combinaisons';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'La table teste $count combinaisons et garde les lignes dont la sortie vaut $value.';
  }

  @override
  String get stepCanonical => 'Construire la forme canonique';

  @override
  String stepGroup(Object index) {
    return 'Simplifier le groupe $index';
  }

  @override
  String get stepMinimal => 'Résultat minimal';

  @override
  String get stepNoRedundant => 'Il ne reste aucun groupe redondant.';

  @override
  String stepPosGroup(Object term) {
    return 'Le groupe élimine les variables qui changent et garde $term.';
  }

  @override
  String get noteDistributive => 'Distributivité';

  @override
  String get noteComplement => 'Complément';

  @override
  String get noteIdentity => 'Identité';

  @override
  String noteEliminated(Object variables) {
    return '$variables changent et s\'éliminent par complément';
  }

  @override
  String get noteUnique => 'Aucune autre combinaison possible.';

  @override
  String get lawConstantNegation => 'Négation d\'une constante';

  @override
  String get lawAnnulment => 'Élément absorbant';

  @override
  String get lawIdentity => 'Élément neutre';

  @override
  String get lawXorConstant => 'XOR avec une constante';

  @override
  String get lawDoubleNegation => 'Double négation';

  @override
  String get lawIdempotence => 'Idempotence';

  @override
  String get lawXorSelf => 'XOR avec soi-même';

  @override
  String get lawComplement => 'Complément';

  @override
  String get lawAbsorption => 'Absorption';

  @override
  String get lawAdjacency => 'Distributivité et complément';

  @override
  String get lawConsensus => 'Consensus';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'Négation du XOR';

  @override
  String get lawXorDefinition => 'Définition du XOR';

  @override
  String get lawDistributive => 'Distributivité';

  @override
  String get lawMinimalCover =>
      'Couverture minimale (consensus / impliquants premiers)';

  @override
  String get lawCommutative => 'Commutativité';

  @override
  String get lawAssociative => 'Associativité';

  @override
  String get karnaughMap => 'Tableau de Karnaugh';

  @override
  String get sopOnes => 'SOP · uns';

  @override
  String get posZeros => 'POS · zéros';

  @override
  String get grayOrder => 'Ordre de Gray';

  @override
  String get kmapHint =>
      'Touche une case pour alterner 0, 1 et X (indifférent). Les bords opposés sont aussi voisins.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Lignes $rows · Colonnes $columns';
  }

  @override
  String get kmapSwipe => 'Fais glisser pour voir les 32 cases';

  @override
  String get kmapWrapHint =>
      'La même couleur sur des bords opposés indique que le groupe continue de l\'autre côté.';

  @override
  String get kmapGroupsOnes => 'Groupes minimaux de uns';

  @override
  String get kmapGroupsZeros => 'Groupes minimaux de zéros';

  @override
  String kmapNoGroups(Object result) {
    return 'Aucun groupe nécessaire. La fonction simplifiée est $result.';
  }

  @override
  String get result => 'Résultat';

  @override
  String kmapCellHint(Object value) {
    return 'Passer à $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minterme $minterm, $assignment, valeur $value';
  }

  @override
  String get kmapDontCare => 'X, indifférent';

  @override
  String kmapCellGroups(Object groups) {
    return 'groupes $groups';
  }

  @override
  String get logicCircuit => 'Circuit logique';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'NAND seul';

  @override
  String get circuitNorOnly => 'NOR seul';

  @override
  String get circuitSimplified => 'Simplifié';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Somme de produits minimale avec AND, OR et NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Suit la structure de l\'expression telle que tu l\'as écrite.';

  @override
  String get circuitNandDesc =>
      'Forme NAND–NAND : la somme de produits minimale avec un seul type de porte.';

  @override
  String get circuitNorDesc =>
      'Forme NOR–NOR : le produit de sommes minimal avec un seul type de porte.';

  @override
  String get circuitZoomHint =>
      'Pince pour zoomer. Touche une entrée pour changer sa valeur.';

  @override
  String get statGates => 'Portes';

  @override
  String get statInputs => 'Entrées';

  @override
  String get statOutput => 'Sortie';

  @override
  String get editInSimulator => 'Modifier dans le simulateur';

  @override
  String get inputs => 'Entrées';

  @override
  String get tabExpressions => 'Expressions';

  @override
  String get tabEditable => 'Table modifiable';

  @override
  String outputLabel(Object index) {
    return 'Sortie f$index';
  }

  @override
  String get expression => 'Expression';

  @override
  String get removeOutput => 'Retirer la sortie';

  @override
  String get addOutput => 'Ajouter une sortie';

  @override
  String get calculate => 'Calculer';

  @override
  String outputsEquivalent(Object count) {
    return 'Les $count sorties sont équivalentes : elles coïncident sur toutes les lignes.';
  }

  @override
  String get outputsDiffer =>
      'Les sorties ne sont pas équivalentes. Les lignes en surbrillance montrent où elles diffèrent.';

  @override
  String get minimalForms => 'Formes minimales';

  @override
  String get variables => 'Variables';

  @override
  String get editableHint =>
      'Touche une valeur de f pour alterner 0, 1 et X (indifférent).';

  @override
  String get allZero => 'Tout à 0';

  @override
  String get allOne => 'Tout à 1';

  @override
  String get sopMinimal => 'SOP minimale';

  @override
  String get posMinimal => 'POS minimale';

  @override
  String get kmapShort => 'Tableau K';

  @override
  String get circuit => 'Circuit';

  @override
  String get numberSystems => 'Systèmes de numération';

  @override
  String get tabConvert => 'Convertir';

  @override
  String get tabOperate => 'Calculer';

  @override
  String get baseBinary => 'Binaire';

  @override
  String get baseOctal => 'Octal';

  @override
  String get baseDecimal => 'Décimal';

  @override
  String get baseHex => 'Hexadécimal';

  @override
  String numberIn(Object base) {
    return 'Nombre en $base';
  }

  @override
  String get procedure => 'Méthode';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → décimal (puissances de $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Décimal → $base (divisions par $radix)';
  }

  @override
  String get twosComplement => 'Complément à deux';

  @override
  String bitsCount(Object count) {
    return '$count bits';
  }

  @override
  String twosNegative(Object value) {
    return 'On inverse les bits de $value et on ajoute 1.';
  }

  @override
  String get twosPositive => 'Positif : le bit de signe vaut 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Ne tient pas sur $bits bits (plage $min à $max).';
  }

  @override
  String get firstNumber => 'Premier nombre';

  @override
  String get secondNumber => 'Deuxième nombre';

  @override
  String get shiftPositions => 'Positions (décimal)';

  @override
  String remainderLine(Object value) {
    return 'Reste : $value';
  }

  @override
  String get bitwise => 'Bit à bit';

  @override
  String copyValue(Object base) {
    return 'Copier $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base copié';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   reste $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Restes de bas en haut : $digits';
  }

  @override
  String get opAdd => 'Addition';

  @override
  String get opSubtract => 'Soustraction';

  @override
  String get opMultiply => 'Multiplication';

  @override
  String get opDivide => 'Division entière';

  @override
  String opBitwise(Object name) {
    return '$name bit à bit';
  }

  @override
  String get opShiftLeft => 'Décalage à gauche';

  @override
  String get opShiftRight => 'Décalage à droite';

  @override
  String get historyClearTitle => 'Effacer tout l\'historique ?';

  @override
  String get cannotUndo => 'Cette action est irréversible.';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get historyEmpty =>
      'Les expressions que tu résous apparaîtront ici. Elles sont enregistrées automatiquement sur ton téléphone.';

  @override
  String get learn => 'Apprendre';

  @override
  String get logicGates => 'Portes logiques';

  @override
  String get gatesHint => 'Touche une porte pour voir sa table de vérité.';

  @override
  String get booleanLaws => 'Lois de l\'algèbre de Boole';

  @override
  String get lawsHint =>
      'Chaque loi a un exemple que tu peux résoudre étape par étape.';

  @override
  String get notation => 'Notation acceptée';

  @override
  String get tryIt => 'Essayer';

  @override
  String get constants => 'Constantes';

  @override
  String get gateNotDesc => 'Inverse l\'entrée : 1 devient 0 et 0 devient 1.';

  @override
  String get gateAndDesc => 'Vaut 1 seulement si toutes ses entrées valent 1.';

  @override
  String get gateOrDesc => 'Vaut 1 si au moins une entrée vaut 1.';

  @override
  String get gateXorDesc => 'Vaut 1 quand les entrées sont différentes.';

  @override
  String get gateNandDesc =>
      'AND inversée. Elle est universelle : on peut construire n\'importe quel circuit avec elle.';

  @override
  String get gateNorDesc => 'OR inversée. Elle est aussi universelle.';

  @override
  String get gateXnorDesc =>
      'XOR inversée : vaut 1 quand les entrées sont égales.';

  @override
  String get simulator => 'Simulateur';

  @override
  String get replaceBoardTitle => 'Remplacer le plan de travail ?';

  @override
  String get replaceBoardBody =>
      'Le simulateur contient un circuit enregistré. Si tu charges le nouveau, il sera perdu.';

  @override
  String get keep => 'Garder';

  @override
  String get replace => 'Remplacer';

  @override
  String get removeConnections => 'Retirer ses connexions';

  @override
  String get deletePart => 'Supprimer le composant';

  @override
  String get clearBoardTitle => 'Vider le plan de travail ?';

  @override
  String get clearBoardBody => 'Tous les composants seront retirés.';

  @override
  String get clear => 'Vider';

  @override
  String get partSwitch => 'Interrupteur';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Constante';

  @override
  String partGate(Object name) {
    return 'Porte $name';
  }

  @override
  String get howToUse => 'Mode d\'emploi';

  @override
  String get howToUseTitle => 'Comment utiliser le simulateur';

  @override
  String get howToUseBody =>
      '• Ajoute des composants depuis la barre du bas.\n• Fais glisser un composant pour le déplacer.\n• Touche la sortie d\'un composant (à droite) puis une entrée (à gauche) pour les relier.\n• Touche une entrée connectée pour libérer son fil.\n• Touche un interrupteur pour changer sa valeur.\n• Appuie longuement sur un composant pour changer ses entrées ou le supprimer.\n• Pince pour zoomer et fais glisser le fond pour te déplacer.\n\nLe plan de travail est enregistré automatiquement.';

  @override
  String get gotIt => 'Compris';

  @override
  String get clearBoard => 'Vider le plan';

  @override
  String get wireHint => 'Touche l\'entrée à laquelle tu veux relier le fil.';

  @override
  String get simulatorEmpty =>
      'Ajoute des interrupteurs, des portes et une LED depuis la barre du bas pour commencer.';

  @override
  String addPart(Object name) {
    return 'Ajouter $name';
  }

  @override
  String get share => 'Partager';

  @override
  String get shareText => 'Partager en texte';

  @override
  String get shareImage => 'Partager en image';

  @override
  String get shareFooter => 'Résolu avec BoolLab';

  @override
  String get shareError => 'Impossible de partager.';

  @override
  String get stepsHeading => 'Étapes';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get linkError => 'Impossible d\'ouvrir le lien.';
}
