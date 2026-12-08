// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Resolva lógica sem\npular os passos.';

  @override
  String get homeIntro =>
      'Digite uma expressão e transforme-a em uma explicação que você possa estudar.';

  @override
  String get expressionLabel => 'Expressão booleana';

  @override
  String get opNegation => 'Negação';

  @override
  String get opOpenParen => 'Abrir parêntese';

  @override
  String get opCloseParen => 'Fechar parêntese';

  @override
  String get solveStepByStep => 'Resolver passo a passo';

  @override
  String get recent => 'Recentes';

  @override
  String get tools => 'Ferramentas';

  @override
  String get toolsIntro =>
      'Tudo o que você precisa para praticar e conferir seus exercícios.';

  @override
  String get toolSimplify => 'Simplificar expressões';

  @override
  String get toolSimplifyDesc => 'Leis passo a passo, SOP e POS mínimas';

  @override
  String get toolKarnaugh => 'Mapa de Karnaugh';

  @override
  String get toolKarnaughDesc => 'Agrupe e minimize de 2 a 5 variáveis';

  @override
  String get toolTruthTable => 'Tabela-verdade';

  @override
  String get toolTruthTableDesc =>
      'Várias saídas, equivalências e tabela editável';

  @override
  String get toolCircuits => 'Circuitos lógicos';

  @override
  String get toolCircuitsDesc => 'Comum, só NAND ou só NOR, com simulação';

  @override
  String get toolSimulator => 'Simulador de circuitos';

  @override
  String get toolSimulatorDesc =>
      'Monte seu circuito com chaves, portas e LEDs';

  @override
  String get toolNumbers => 'Sistemas numéricos';

  @override
  String get toolNumbersDesc =>
      'Binário, octal, decimal, hexadecimal e operações';

  @override
  String get toolLearn => 'Aprender';

  @override
  String get toolLearnDesc => 'Portas, leis e notação';

  @override
  String get history => 'Histórico';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma do sistema';

  @override
  String get emptyMapTitle => 'Criar mapa vazio';

  @override
  String get emptyMapBody => 'Escolha quantas variáveis a função terá.';

  @override
  String variablesCount(Object count) {
    return '$count variáveis';
  }

  @override
  String get errorEmptyExpression => 'Digite uma expressão.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'São aceitas até $limit variáveis.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Símbolo inesperado: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Símbolo inválido: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Falta fechar um parêntese.';

  @override
  String get errorIncompleteExpression => 'A expressão está incompleta.';

  @override
  String get errorMapVariables =>
      'O mapa de Karnaugh exige de 2 a 5 variáveis.';

  @override
  String get errorInvalidTerms =>
      'Os mintermos devem ser válidos e não se repetir.';

  @override
  String get errorEmptyNumber => 'Digite um número.';

  @override
  String errorInvalidDigit(Object digit) {
    return '“$digit” não é um dígito válido nesta base.';
  }

  @override
  String get errorBitwiseNegative =>
      'Operações bit a bit usam números não negativos.';

  @override
  String get errorDivisionByZero => 'Não é possível dividir por zero.';

  @override
  String get errorShiftTooLarge => 'Deslocamento grande demais.';

  @override
  String get errorAtLeastOneExpression => 'Digite pelo menos uma expressão.';

  @override
  String get solution => 'Solução';

  @override
  String get copyResult => 'Copiar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get yourExpression => 'Sua expressão';

  @override
  String get minimalSop => 'Soma de produtos mínima (SOP)';

  @override
  String get minimalPos => 'Produto de somas mínimo (POS)';

  @override
  String get viewCircuit => 'Ver circuito lógico';

  @override
  String get lawSimplification => 'Simplificação';

  @override
  String get lawsNone =>
      'A expressão não pode ser mais simplificada com as leis da álgebra de Boole.';

  @override
  String get lawsIntro =>
      'Cada passo aplica uma lei e mostra a parte que muda.';

  @override
  String get tabularMethod => 'Método tabular (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Confere o resultado com a forma canônica e os grupos.';

  @override
  String get truthTable => 'Tabela-verdade';

  @override
  String verified(Object result, Object count) {
    return 'Verificado: f = $result coincide com sua expressão nas $count combinações.';
  }

  @override
  String get stepOriginal => 'Expressão original';

  @override
  String get stepEvaluate => 'Avaliar combinações';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'A tabela testa $count combinações e mantém as linhas cuja saída é $value.';
  }

  @override
  String get stepCanonical => 'Montar a forma canônica';

  @override
  String stepGroup(Object index) {
    return 'Simplificar o grupo $index';
  }

  @override
  String get stepMinimal => 'Resultado mínimo';

  @override
  String get stepNoRedundant => 'Não restam grupos redundantes.';

  @override
  String stepPosGroup(Object term) {
    return 'O grupo elimina as variáveis que mudam e mantém $term.';
  }

  @override
  String get noteDistributive => 'Distributiva';

  @override
  String get noteComplement => 'Complemento';

  @override
  String get noteIdentity => 'Identidade';

  @override
  String noteEliminated(Object variables) {
    return '$variables mudam e se eliminam por complemento';
  }

  @override
  String get noteUnique => 'Não admite outra combinação.';

  @override
  String get lawConstantNegation => 'Negação de constante';

  @override
  String get lawAnnulment => 'Anulação';

  @override
  String get lawIdentity => 'Identidade';

  @override
  String get lawXorConstant => 'XOR com constante';

  @override
  String get lawDoubleNegation => 'Dupla negação';

  @override
  String get lawIdempotence => 'Idempotência';

  @override
  String get lawXorSelf => 'XOR consigo mesmo';

  @override
  String get lawComplement => 'Complemento';

  @override
  String get lawAbsorption => 'Absorção';

  @override
  String get lawAdjacency => 'Distributiva e complemento';

  @override
  String get lawConsensus => 'Consenso';

  @override
  String get lawDeMorgan => 'De Morgan';

  @override
  String get lawXorNegation => 'Negação de XOR';

  @override
  String get lawXorDefinition => 'Definição de XOR';

  @override
  String get lawDistributive => 'Distributiva';

  @override
  String get lawMinimalCover =>
      'Cobertura mínima (consenso / implicantes primos)';

  @override
  String get lawCommutative => 'Comutativa';

  @override
  String get lawAssociative => 'Associativa';

  @override
  String get karnaughMap => 'Mapa de Karnaugh';

  @override
  String get sopOnes => 'SOP · uns';

  @override
  String get posZeros => 'POS · zeros';

  @override
  String get grayOrder => 'Ordem Gray';

  @override
  String get kmapHint =>
      'Toque uma célula para alternar 0, 1 e X (irrelevante). As bordas opostas também são vizinhas.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Linhas $rows · Colunas $columns';
  }

  @override
  String get kmapSwipe => 'Deslize para ver as 32 células';

  @override
  String get kmapWrapHint =>
      'A mesma cor em bordas opostas indica que o grupo continua do outro lado.';

  @override
  String get kmapGroupsOnes => 'Grupos mínimos de uns';

  @override
  String get kmapGroupsZeros => 'Grupos mínimos de zeros';

  @override
  String kmapNoGroups(Object result) {
    return 'Nenhum grupo é necessário. A função simplificada é $result.';
  }

  @override
  String get result => 'Resultado';

  @override
  String kmapCellHint(Object value) {
    return 'Mudar para $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Mintermo $minterm, $assignment, valor $value';
  }

  @override
  String get kmapDontCare => 'X, irrelevante';

  @override
  String kmapCellGroups(Object groups) {
    return 'grupos $groups';
  }

  @override
  String get logicCircuit => 'Circuito lógico';

  @override
  String get circuitCommon => 'Comum';

  @override
  String get circuitNandOnly => 'Só NAND';

  @override
  String get circuitNorOnly => 'Só NOR';

  @override
  String get circuitSimplified => 'Simplificada';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Soma de produtos mínima com AND, OR e NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Segue a estrutura da expressão como você a escreveu.';

  @override
  String get circuitNandDesc =>
      'Forma NAND–NAND: a soma de produtos mínima com um só tipo de porta.';

  @override
  String get circuitNorDesc =>
      'Forma NOR–NOR: o produto de somas mínimo com um só tipo de porta.';

  @override
  String get circuitZoomHint =>
      'Faça pinça para dar zoom. Toque uma entrada para mudar seu valor.';

  @override
  String get statGates => 'Portas';

  @override
  String get statInputs => 'Entradas';

  @override
  String get statOutput => 'Saída';

  @override
  String get editInSimulator => 'Editar no simulador';

  @override
  String get inputs => 'Entradas';

  @override
  String get tabExpressions => 'Expressões';

  @override
  String get tabEditable => 'Tabela editável';

  @override
  String outputLabel(Object index) {
    return 'Saída f$index';
  }

  @override
  String get expression => 'Expressão';

  @override
  String get removeOutput => 'Remover saída';

  @override
  String get addOutput => 'Adicionar saída';

  @override
  String get calculate => 'Calcular';

  @override
  String outputsEquivalent(Object count) {
    return 'As $count saídas são equivalentes: coincidem em todas as linhas.';
  }

  @override
  String get outputsDiffer =>
      'As saídas não são equivalentes. As linhas destacadas são onde diferem.';

  @override
  String get minimalForms => 'Formas mínimas';

  @override
  String get variables => 'Variáveis';

  @override
  String get editableHint =>
      'Toque um valor de f para alternar entre 0, 1 e X (irrelevante).';

  @override
  String get allZero => 'Tudo 0';

  @override
  String get allOne => 'Tudo 1';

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
  String get tabConvert => 'Converter';

  @override
  String get tabOperate => 'Operar';

  @override
  String get baseBinary => 'Binário';

  @override
  String get baseOctal => 'Octal';

  @override
  String get baseDecimal => 'Decimal';

  @override
  String get baseHex => 'Hexadecimal';

  @override
  String numberIn(Object base) {
    return 'Número em $base';
  }

  @override
  String get procedure => 'Procedimento';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → decimal (potências de $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Decimal → $base (divisões por $radix)';
  }

  @override
  String get twosComplement => 'Complemento de 2';

  @override
  String bitsCount(Object count) {
    return '$count bits';
  }

  @override
  String twosNegative(Object value) {
    return 'Invertem-se os bits de $value e soma-se 1.';
  }

  @override
  String get twosPositive => 'Positivo: o bit de sinal é 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Não cabe em $bits bits (intervalo de $min a $max).';
  }

  @override
  String get firstNumber => 'Primeiro número';

  @override
  String get secondNumber => 'Segundo número';

  @override
  String get shiftPositions => 'Posições (decimal)';

  @override
  String remainderLine(Object value) {
    return 'Resto: $value';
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
    return '$dividend ÷ $radix = $quotient   resto $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Restos de baixo para cima: $digits';
  }

  @override
  String get opAdd => 'Soma';

  @override
  String get opSubtract => 'Subtração';

  @override
  String get opMultiply => 'Multiplicação';

  @override
  String get opDivide => 'Divisão inteira';

  @override
  String opBitwise(Object name) {
    return '$name bit a bit';
  }

  @override
  String get opShiftLeft => 'Deslocar à esquerda';

  @override
  String get opShiftRight => 'Deslocar à direita';

  @override
  String get historyClearTitle => 'Apagar todo o histórico?';

  @override
  String get cannotUndo => 'Esta ação não pode ser desfeita.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Apagar';

  @override
  String get clearAll => 'Apagar tudo';

  @override
  String get historyEmpty =>
      'As expressões que você resolver aparecerão aqui. Elas são salvas automaticamente no seu celular.';

  @override
  String get learn => 'Aprender';

  @override
  String get logicGates => 'Portas lógicas';

  @override
  String get gatesHint => 'Toque uma porta para ver sua tabela-verdade.';

  @override
  String get booleanLaws => 'Leis da álgebra de Boole';

  @override
  String get lawsHint =>
      'Cada lei tem um exemplo que você pode resolver passo a passo.';

  @override
  String get notation => 'Notação aceita';

  @override
  String get tryIt => 'Testar';

  @override
  String get constants => 'Constantes';

  @override
  String get gateNotDesc => 'Inverte a entrada: 1 vira 0 e 0 vira 1.';

  @override
  String get gateAndDesc => 'Vale 1 somente se todas as entradas valem 1.';

  @override
  String get gateOrDesc => 'Vale 1 se pelo menos uma entrada vale 1.';

  @override
  String get gateXorDesc => 'Vale 1 quando as entradas são diferentes.';

  @override
  String get gateNandDesc =>
      'AND negada. É universal: com ela se constrói qualquer circuito.';

  @override
  String get gateNorDesc => 'OR negada. Também é universal.';

  @override
  String get gateXnorDesc =>
      'XOR negada: vale 1 quando as entradas são iguais.';

  @override
  String get simulator => 'Simulador';

  @override
  String get replaceBoardTitle => 'Substituir o quadro?';

  @override
  String get replaceBoardBody =>
      'O simulador tem um circuito salvo. Se você carregar o novo, ele será perdido.';

  @override
  String get keep => 'Manter';

  @override
  String get replace => 'Substituir';

  @override
  String get removeConnections => 'Remover suas conexões';

  @override
  String get deletePart => 'Excluir peça';

  @override
  String get clearBoardTitle => 'Limpar o quadro?';

  @override
  String get clearBoardBody => 'Todas as peças serão removidas.';

  @override
  String get clear => 'Limpar';

  @override
  String get partSwitch => 'Chave';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Constante';

  @override
  String partGate(Object name) {
    return 'Porta $name';
  }

  @override
  String get howToUse => 'Como usar';

  @override
  String get howToUseTitle => 'Como usar o simulador';

  @override
  String get howToUseBody =>
      '• Adicione peças pela barra inferior.\n• Arraste uma peça para movê-la.\n• Toque a saída de uma peça (direita) e depois uma entrada (esquerda) para conectá-las.\n• Toque uma entrada conectada para soltar seu fio.\n• Toque uma chave para mudar seu valor.\n• Mantenha uma peça pressionada para mudar suas entradas ou excluí-la.\n• Faça pinça para dar zoom e arraste o fundo para se mover.\n\nO quadro é salvo automaticamente.';

  @override
  String get gotIt => 'Entendi';

  @override
  String get clearBoard => 'Limpar quadro';

  @override
  String get wireHint => 'Toque a entrada à qual deseja conectar o fio.';

  @override
  String get simulatorEmpty =>
      'Adicione chaves, portas e um LED pela barra inferior para começar.';

  @override
  String addPart(Object name) {
    return 'Adicionar $name';
  }

  @override
  String get share => 'Compartilhar';

  @override
  String get shareText => 'Compartilhar como texto';

  @override
  String get shareImage => 'Compartilhar como imagem';

  @override
  String get shareFooter => 'Resolvido com BoolLab';

  @override
  String get shareError => 'Não foi possível compartilhar.';

  @override
  String get stepsHeading => 'Passos';

  @override
  String get pro => 'BoolLab Pro';

  @override
  String get proTitle => 'Estude sem anúncios';

  @override
  String get proSubtitle =>
      'Um único pagamento e o BoolLab fica sem anúncios para sempre.';

  @override
  String get proBenefitNoAds => 'Sem banners nem anúncios em tela cheia';

  @override
  String get proBenefitOnce => 'Pagamento único, sem assinatura';

  @override
  String get proBenefitRestore =>
      'Restaurado ao reinstalar com a mesma conta do Google';

  @override
  String get proBenefitSupport =>
      'Você apoia o desenvolvimento de novas ferramentas';

  @override
  String proBuy(String price) {
    return 'Comprar por $price';
  }

  @override
  String get proBuyNoPrice => 'Comprar BoolLab Pro';

  @override
  String get proRestore => 'Restaurar compra';

  @override
  String get proActive => 'Você já tem o BoolLab Pro';

  @override
  String get proActiveBody =>
      'Obrigado pelo seu apoio. Você não verá anúncios no app.';

  @override
  String get proStoreUnavailable =>
      'O Google Play não está disponível no momento. Verifique sua conexão.';

  @override
  String get proPending => 'Processando a compra…';

  @override
  String get proPurchased => 'Obrigado! Agora você tem o BoolLab Pro.';

  @override
  String get proRestored => 'Compra restaurada.';

  @override
  String get proError => 'Não foi possível concluir a compra. Tente novamente.';

  @override
  String get proNotFound =>
      'Não encontramos uma compra do BoolLab Pro nesta conta.';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get adPrivacy => 'Privacidade de anúncios';

  @override
  String get linkError => 'Não foi possível abrir o link.';
}
