// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => '論理の問題を、\n途中式まで丁寧に。';

  @override
  String get homeIntro => '式を入力すると、そのまま勉強に使える解説に変わります。';

  @override
  String get expressionLabel => '論理式';

  @override
  String get opNegation => '否定';

  @override
  String get opOpenParen => '左かっこ';

  @override
  String get opCloseParen => '右かっこ';

  @override
  String get solveStepByStep => 'ステップごとに解く';

  @override
  String get recent => '最近';

  @override
  String get tools => 'ツール';

  @override
  String get toolsIntro => '練習と答え合わせに必要なものがそろっています。';

  @override
  String get toolSimplify => '式の簡単化';

  @override
  String get toolSimplifyDesc => '法則を順に適用、最簡 SOP・POS';

  @override
  String get toolKarnaugh => 'カルノー図';

  @override
  String get toolKarnaughDesc => '2〜5 変数をグループ化して最小化';

  @override
  String get toolTruthTable => '真理値表';

  @override
  String get toolTruthTableDesc => '複数出力、等価判定、編集できる表';

  @override
  String get toolCircuits => '論理回路';

  @override
  String get toolCircuitsDesc => '標準・NAND のみ・NOR のみ、シミュレーション付き';

  @override
  String get toolSimulator => '回路シミュレーター';

  @override
  String get toolSimulatorDesc => 'スイッチ、ゲート、LED で回路を組み立て';

  @override
  String get toolNumbers => '基数変換';

  @override
  String get toolNumbersDesc => '2 進数・8 進数・10 進数・16 進数と演算';

  @override
  String get toolLearn => '学ぶ';

  @override
  String get toolLearnDesc => 'ゲート、法則、表記法';

  @override
  String get history => '履歴';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システムの言語';

  @override
  String get emptyMapTitle => '空のカルノー図を作成';

  @override
  String get emptyMapBody => '関数の変数の数を選んでください。';

  @override
  String variablesCount(Object count) {
    return '$count 変数';
  }

  @override
  String get errorEmptyExpression => '式を入力してください。';

  @override
  String errorTooManyVariables(Object limit) {
    return '変数は $limit 個まで使えます。';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return '予期しない記号です：$symbol';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return '無効な記号です：$symbol';
  }

  @override
  String get errorMissingParenthesis => '閉じていないかっこがあります。';

  @override
  String get errorIncompleteExpression => '式が不完全です。';

  @override
  String get errorMapVariables => 'カルノー図には 2〜5 個の変数が必要です。';

  @override
  String get errorInvalidTerms => '最小項は有効な値で、重複しないようにしてください。';

  @override
  String get errorEmptyNumber => '数値を入力してください。';

  @override
  String errorInvalidDigit(Object digit) {
    return '「$digit」はこの基数では使えない数字です。';
  }

  @override
  String get errorBitwiseNegative => 'ビット演算には 0 以上の数を使ってください。';

  @override
  String get errorDivisionByZero => '0 で割ることはできません。';

  @override
  String get errorShiftTooLarge => 'シフト量が大きすぎます。';

  @override
  String get errorAtLeastOneExpression => '式を 1 つ以上入力してください。';

  @override
  String get solution => '解答';

  @override
  String get copyResult => '結果をコピー';

  @override
  String get resultCopied => '結果をコピーしました';

  @override
  String get yourExpression => '入力した式';

  @override
  String get minimalSop => '最簡積和形（SOP）';

  @override
  String get minimalPos => '最簡和積形（POS）';

  @override
  String get viewCircuit => '論理回路を見る';

  @override
  String get lawSimplification => '簡単化';

  @override
  String get lawsNone => 'この式はブール代数の法則でこれ以上簡単にできません。';

  @override
  String get lawsIntro => '各ステップで法則を 1 つ適用し、変わる部分を示します。';

  @override
  String get tabularMethod => 'クワイン・マクラスキー法';

  @override
  String get tabularIntro => '標準形とグループで結果を確認します。';

  @override
  String get truthTable => '真理値表';

  @override
  String verified(Object result, Object count) {
    return '確認済み：f = $result は全 $count 通りの組み合わせで入力した式と一致します。';
  }

  @override
  String get stepOriginal => '元の式';

  @override
  String get stepEvaluate => '組み合わせを評価';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return '表で $count 通りの組み合わせを調べ、出力が $value の行を残します。';
  }

  @override
  String get stepCanonical => '標準形を作る';

  @override
  String stepGroup(Object index) {
    return 'グループ $index を簡単化';
  }

  @override
  String get stepMinimal => '最簡形';

  @override
  String get stepNoRedundant => '冗長なグループは残っていません。';

  @override
  String stepPosGroup(Object term) {
    return 'グループ内で変化する変数を消去し、$term が残ります。';
  }

  @override
  String get noteDistributive => '分配則';

  @override
  String get noteComplement => '補元則';

  @override
  String get noteIdentity => '恒等則';

  @override
  String noteEliminated(Object variables) {
    return '$variables は変化するため補元則で消去';
  }

  @override
  String get noteUnique => 'ほかの組み合わせはありません。';

  @override
  String get lawConstantNegation => '定数の否定';

  @override
  String get lawAnnulment => '零元・単位元則';

  @override
  String get lawIdentity => '恒等則';

  @override
  String get lawXorConstant => '定数との XOR';

  @override
  String get lawDoubleNegation => '二重否定';

  @override
  String get lawIdempotence => 'べき等則';

  @override
  String get lawXorSelf => '自身との XOR';

  @override
  String get lawComplement => '補元則';

  @override
  String get lawAbsorption => '吸収則';

  @override
  String get lawAdjacency => '分配則と補元則';

  @override
  String get lawConsensus => 'コンセンサス則';

  @override
  String get lawDeMorgan => 'ド・モルガンの法則';

  @override
  String get lawXorNegation => 'XOR の否定';

  @override
  String get lawXorDefinition => 'XOR の定義';

  @override
  String get lawDistributive => '分配則';

  @override
  String get lawMinimalCover => '最小被覆（コンセンサス / 主項）';

  @override
  String get lawCommutative => '交換則';

  @override
  String get lawAssociative => '結合則';

  @override
  String get karnaughMap => 'カルノー図';

  @override
  String get sopOnes => 'SOP · 1 を囲む';

  @override
  String get posZeros => 'POS · 0 を囲む';

  @override
  String get grayOrder => 'グレイコード順';

  @override
  String get kmapHint => 'セルをタップすると 0、1、X（ドントケア）が切り替わります。向かい合う端どうしも隣接しています。';

  @override
  String kmapAxes(Object rows, Object columns) {
    return '行 $rows · 列 $columns';
  }

  @override
  String get kmapSwipe => 'スワイプして 32 セルすべてを表示';

  @override
  String get kmapWrapHint => '向かい合う端が同じ色なら、そのグループは反対側につながっています。';

  @override
  String get kmapGroupsOnes => '1 の最小グループ';

  @override
  String get kmapGroupsZeros => '0 の最小グループ';

  @override
  String kmapNoGroups(Object result) {
    return 'グループは不要です。簡単化した関数は $result です。';
  }

  @override
  String get result => '結果';

  @override
  String kmapCellHint(Object value) {
    return '$value に変更';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return '最小項 $minterm、$assignment、値 $value';
  }

  @override
  String get kmapDontCare => 'X、ドントケア';

  @override
  String kmapCellGroups(Object groups) {
    return 'グループ $groups';
  }

  @override
  String get logicCircuit => '論理回路';

  @override
  String get circuitCommon => '標準';

  @override
  String get circuitNandOnly => 'NAND のみ';

  @override
  String get circuitNorOnly => 'NOR のみ';

  @override
  String get circuitSimplified => '簡単化後';

  @override
  String get circuitOriginal => '元の式';

  @override
  String get circuitCommonSimplifiedDesc => 'AND、OR、NOT による最簡積和形です。';

  @override
  String get circuitCommonOriginalDesc => '入力した式の構造どおりに組んだ回路です。';

  @override
  String get circuitNandDesc => 'NAND–NAND 形式：1 種類のゲートだけで最簡積和形を実現します。';

  @override
  String get circuitNorDesc => 'NOR–NOR 形式：1 種類のゲートだけで最簡和積形を実現します。';

  @override
  String get circuitZoomHint => 'ピンチで拡大・縮小。入力をタップすると値が変わります。';

  @override
  String get statGates => 'ゲート';

  @override
  String get statInputs => '入力';

  @override
  String get statOutput => '出力';

  @override
  String get editInSimulator => 'シミュレーターで編集';

  @override
  String get inputs => '入力';

  @override
  String get tabExpressions => '式';

  @override
  String get tabEditable => '編集できる表';

  @override
  String outputLabel(Object index) {
    return '出力 f$index';
  }

  @override
  String get expression => '式';

  @override
  String get removeOutput => '出力を削除';

  @override
  String get addOutput => '出力を追加';

  @override
  String get calculate => '計算';

  @override
  String outputsEquivalent(Object count) {
    return '$count 個の出力は等価です。すべての行で一致します。';
  }

  @override
  String get outputsDiffer => '出力は等価ではありません。異なる行を強調表示しています。';

  @override
  String get minimalForms => '最簡形';

  @override
  String get variables => '変数';

  @override
  String get editableHint => 'f の値をタップすると 0、1、X（ドントケア）が切り替わります。';

  @override
  String get allZero => 'すべて 0';

  @override
  String get allOne => 'すべて 1';

  @override
  String get sopMinimal => '最簡 SOP';

  @override
  String get posMinimal => '最簡 POS';

  @override
  String get kmapShort => 'カルノー図';

  @override
  String get circuit => '回路';

  @override
  String get numberSystems => '基数変換';

  @override
  String get tabConvert => '変換';

  @override
  String get tabOperate => '演算';

  @override
  String get baseBinary => '2 進数';

  @override
  String get baseOctal => '8 進数';

  @override
  String get baseDecimal => '10 進数';

  @override
  String get baseHex => '16 進数';

  @override
  String numberIn(Object base) {
    return '$base';
  }

  @override
  String get procedure => '計算過程';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → 10 進数（$radix のべき乗）';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return '10 進数 → $base（$radix で割る）';
  }

  @override
  String get twosComplement => '2 の補数';

  @override
  String bitsCount(Object count) {
    return '$count ビット';
  }

  @override
  String twosNegative(Object value) {
    return '$value のビットを反転して 1 を足します。';
  }

  @override
  String get twosPositive => '正の数：符号ビットは 0 です。';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return '$bits ビットに収まりません（範囲 $min〜$max）。';
  }

  @override
  String get firstNumber => '1 つ目の数';

  @override
  String get secondNumber => '2 つ目の数';

  @override
  String get shiftPositions => 'シフト量（10 進数）';

  @override
  String remainderLine(Object value) {
    return '余り：$value';
  }

  @override
  String get bitwise => 'ビットごと';

  @override
  String copyValue(Object base) {
    return '$baseをコピー';
  }

  @override
  String valueCopied(Object base) {
    return '$baseをコピーしました';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   余り $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return '余りを下から上へ：$digits';
  }

  @override
  String get opAdd => '加算';

  @override
  String get opSubtract => '減算';

  @override
  String get opMultiply => '乗算';

  @override
  String get opDivide => '整数除算';

  @override
  String opBitwise(Object name) {
    return 'ビットごとの $name';
  }

  @override
  String get opShiftLeft => '左シフト';

  @override
  String get opShiftRight => '右シフト';

  @override
  String get historyClearTitle => '履歴をすべて削除しますか？';

  @override
  String get cannotUndo => 'この操作は取り消せません。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get clearAll => 'すべて削除';

  @override
  String get historyEmpty => '解いた式がここに表示されます。スマートフォンに自動で保存されます。';

  @override
  String get learn => '学ぶ';

  @override
  String get logicGates => '論理ゲート';

  @override
  String get gatesHint => 'ゲートをタップすると真理値表が表示されます。';

  @override
  String get booleanLaws => 'ブール代数の法則';

  @override
  String get lawsHint => '各法則には、ステップごとに解ける例があります。';

  @override
  String get notation => '使える表記';

  @override
  String get tryIt => '試す';

  @override
  String get constants => '定数';

  @override
  String get gateNotDesc => '入力を反転します。1 は 0 に、0 は 1 になります。';

  @override
  String get gateAndDesc => 'すべての入力が 1 のときだけ 1 を出力します。';

  @override
  String get gateOrDesc => '少なくとも 1 つの入力が 1 なら 1 を出力します。';

  @override
  String get gateXorDesc => '入力が異なるとき 1 を出力します。';

  @override
  String get gateNandDesc => 'AND の否定。万能ゲートで、これだけでどんな回路も作れます。';

  @override
  String get gateNorDesc => 'OR の否定。これも万能ゲートです。';

  @override
  String get gateXnorDesc => 'XOR の否定。入力が等しいとき 1 を出力します。';

  @override
  String get simulator => 'シミュレーター';

  @override
  String get replaceBoardTitle => 'ボードを置き換えますか？';

  @override
  String get replaceBoardBody => 'シミュレーターには保存された回路があります。新しい回路を読み込むと置き換わります。';

  @override
  String get keep => '残す';

  @override
  String get replace => '置き換える';

  @override
  String get removeConnections => '接続を外す';

  @override
  String get deletePart => '部品を削除';

  @override
  String get clearBoardTitle => 'ボードを空にしますか？';

  @override
  String get clearBoardBody => 'すべての部品が削除されます。';

  @override
  String get clear => '空にする';

  @override
  String get partSwitch => 'スイッチ';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => '定数';

  @override
  String partGate(Object name) {
    return '$name ゲート';
  }

  @override
  String get howToUse => '使い方';

  @override
  String get howToUseTitle => 'シミュレーターの使い方';

  @override
  String get howToUseBody =>
      '• 下のバーから部品を追加します。\n• 部品をドラッグして移動します。\n• 部品の出力（右）をタップし、次に入力（左）をタップすると接続されます。\n• 接続済みの入力をタップすると配線が外れます。\n• スイッチをタップすると値が切り替わります。\n• 部品を長押しすると、入力数の変更や削除ができます。\n• ピンチで拡大・縮小、背景をドラッグして移動します。\n\nボードは自動で保存されます。';

  @override
  String get gotIt => 'OK';

  @override
  String get clearBoard => 'ボードを空にする';

  @override
  String get wireHint => '配線をつなぐ入力をタップしてください。';

  @override
  String get simulatorEmpty => '下のバーからスイッチ、ゲート、LED を追加して始めましょう。';

  @override
  String addPart(Object name) {
    return '$nameを追加';
  }

  @override
  String get share => '共有';

  @override
  String get shareText => 'テキストで共有';

  @override
  String get shareImage => '画像で共有';

  @override
  String get shareFooter => 'BoolLab で解きました';

  @override
  String get shareError => '共有できませんでした。';

  @override
  String get stepsHeading => '手順';

  @override
  String get moreOptions => 'その他のオプション';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get linkError => 'リンクを開けませんでした。';
}
