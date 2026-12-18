// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => '解逻辑题，\n每一步都不跳过。';

  @override
  String get homeIntro => '输入一个表达式，把它变成真正能用来学习的讲解。';

  @override
  String get expressionLabel => '布尔表达式';

  @override
  String get opNegation => '非';

  @override
  String get opOpenParen => '左括号';

  @override
  String get opCloseParen => '右括号';

  @override
  String get solveStepByStep => '分步求解';

  @override
  String get recent => '最近';

  @override
  String get tools => '工具';

  @override
  String get toolsIntro => '练习和检查习题所需的一切。';

  @override
  String get toolSimplify => '化简表达式';

  @override
  String get toolSimplifyDesc => '逐步应用定律，最简 SOP 与 POS';

  @override
  String get toolKarnaugh => '卡诺图';

  @override
  String get toolKarnaughDesc => '对 2 到 5 个变量分组并化简';

  @override
  String get toolTruthTable => '真值表';

  @override
  String get toolTruthTableDesc => '多个输出、等价判断和可编辑表格';

  @override
  String get toolCircuits => '逻辑电路';

  @override
  String get toolCircuitsDesc => '常规、仅 NAND 或仅 NOR，可仿真';

  @override
  String get toolSimulator => '电路仿真器';

  @override
  String get toolSimulatorDesc => '用开关、逻辑门和 LED 搭建电路';

  @override
  String get toolNumbers => '数制';

  @override
  String get toolNumbersDesc => '二进制、八进制、十进制、十六进制及运算';

  @override
  String get toolLearn => '学习';

  @override
  String get toolLearnDesc => '逻辑门、定律和记号';

  @override
  String get history => '历史记录';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get emptyMapTitle => '新建空白卡诺图';

  @override
  String get emptyMapBody => '选择函数的变量个数。';

  @override
  String variablesCount(Object count) {
    return '$count 个变量';
  }

  @override
  String get errorEmptyExpression => '请输入表达式。';

  @override
  String errorTooManyVariables(Object limit) {
    return '最多支持 $limit 个变量。';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return '意外的符号：$symbol。';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return '无效的符号：$symbol。';
  }

  @override
  String get errorMissingParenthesis => '有括号未闭合。';

  @override
  String get errorIncompleteExpression => '表达式不完整。';

  @override
  String get errorMapVariables => '卡诺图需要 2 到 5 个变量。';

  @override
  String get errorInvalidTerms => '最小项必须有效且不能重复。';

  @override
  String get errorEmptyNumber => '请输入一个数。';

  @override
  String errorInvalidDigit(Object digit) {
    return '“$digit”不是该进制下的有效数字。';
  }

  @override
  String get errorBitwiseNegative => '按位运算只能使用非负数。';

  @override
  String get errorDivisionByZero => '不能除以零。';

  @override
  String get errorShiftTooLarge => '移位位数过大。';

  @override
  String get errorAtLeastOneExpression => '请至少输入一个表达式。';

  @override
  String get solution => '解答';

  @override
  String get copyResult => '复制结果';

  @override
  String get resultCopied => '结果已复制';

  @override
  String get yourExpression => '你的表达式';

  @override
  String get minimalSop => '最简积之和（SOP）';

  @override
  String get minimalPos => '最简和之积（POS）';

  @override
  String get viewCircuit => '查看逻辑电路';

  @override
  String get lawSimplification => '化简';

  @override
  String get lawsNone => '该表达式已无法再用布尔代数定律化简。';

  @override
  String get lawsIntro => '每一步应用一条定律，并标出变化的部分。';

  @override
  String get tabularMethod => '列表法（Quine–McCluskey）';

  @override
  String get tabularIntro => '用标准形式和分组验证结果。';

  @override
  String get truthTable => '真值表';

  @override
  String verified(Object result, Object count) {
    return '已验证：f = $result 在全部 $count 种组合下都与你的表达式一致。';
  }

  @override
  String get stepOriginal => '原表达式';

  @override
  String get stepEvaluate => '计算各组合';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return '真值表尝试 $count 种组合，保留输出为 $value 的行。';
  }

  @override
  String get stepCanonical => '构造标准形式';

  @override
  String stepGroup(Object index) {
    return '化简第 $index 组';
  }

  @override
  String get stepMinimal => '最简结果';

  @override
  String get stepNoRedundant => '没有多余的组了。';

  @override
  String stepPosGroup(Object term) {
    return '该组消去变化的变量，保留 $term。';
  }

  @override
  String get noteDistributive => '分配律';

  @override
  String get noteComplement => '互补律';

  @override
  String get noteIdentity => '同一律';

  @override
  String noteEliminated(Object variables) {
    return '$variables 发生变化，由互补律消去';
  }

  @override
  String get noteUnique => '没有其他组合可用。';

  @override
  String get lawConstantNegation => '常量取反';

  @override
  String get lawAnnulment => '0-1 律';

  @override
  String get lawIdentity => '同一律';

  @override
  String get lawXorConstant => 'XOR 与常量';

  @override
  String get lawDoubleNegation => '双重否定律';

  @override
  String get lawIdempotence => '重叠律';

  @override
  String get lawXorSelf => 'XOR 自身';

  @override
  String get lawComplement => '互补律';

  @override
  String get lawAbsorption => '吸收律';

  @override
  String get lawAdjacency => '分配律与互补律';

  @override
  String get lawConsensus => '冗余律（一致律）';

  @override
  String get lawDeMorgan => '德摩根定律';

  @override
  String get lawXorNegation => 'XOR 取反';

  @override
  String get lawXorDefinition => 'XOR 定义';

  @override
  String get lawDistributive => '分配律';

  @override
  String get lawMinimalCover => '最小覆盖（冗余律 / 质蕴涵项）';

  @override
  String get lawCommutative => '交换律';

  @override
  String get lawAssociative => '结合律';

  @override
  String get karnaughMap => '卡诺图';

  @override
  String get sopOnes => 'SOP · 圈 1';

  @override
  String get posZeros => 'POS · 圈 0';

  @override
  String get grayOrder => '格雷码顺序';

  @override
  String get kmapHint => '点按单元格可在 0、1 和 X（无关项）之间切换。相对的边也是相邻的。';

  @override
  String kmapAxes(Object rows, Object columns) {
    return '行 $rows · 列 $columns';
  }

  @override
  String get kmapSwipe => '滑动查看全部 32 个单元格';

  @override
  String get kmapWrapHint => '相对边上颜色相同，表示该组跨边相连。';

  @override
  String get kmapGroupsOnes => '1 的最简分组';

  @override
  String get kmapGroupsZeros => '0 的最简分组';

  @override
  String kmapNoGroups(Object result) {
    return '无需分组。化简后的函数为 $result。';
  }

  @override
  String get result => '结果';

  @override
  String kmapCellHint(Object value) {
    return '改为 $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return '最小项 $minterm，$assignment，值 $value';
  }

  @override
  String get kmapDontCare => 'X，无关项';

  @override
  String kmapCellGroups(Object groups) {
    return '分组 $groups';
  }

  @override
  String get logicCircuit => '逻辑电路';

  @override
  String get circuitCommon => '常规';

  @override
  String get circuitNandOnly => '仅 NAND';

  @override
  String get circuitNorOnly => '仅 NOR';

  @override
  String get circuitSimplified => '化简后';

  @override
  String get circuitOriginal => '原式';

  @override
  String get circuitCommonSimplifiedDesc => '用 AND、OR 和 NOT 实现的最简积之和。';

  @override
  String get circuitCommonOriginalDesc => '按你输入的表达式结构搭建。';

  @override
  String get circuitNandDesc => 'NAND–NAND 形式：只用一种门实现最简积之和。';

  @override
  String get circuitNorDesc => 'NOR–NOR 形式：只用一种门实现最简和之积。';

  @override
  String get circuitZoomHint => '双指缩放。点按输入可改变其值。';

  @override
  String get statGates => '门';

  @override
  String get statInputs => '输入';

  @override
  String get statOutput => '输出';

  @override
  String get editInSimulator => '在仿真器中编辑';

  @override
  String get inputs => '输入';

  @override
  String get tabExpressions => '表达式';

  @override
  String get tabEditable => '可编辑表格';

  @override
  String outputLabel(Object index) {
    return '输出 f$index';
  }

  @override
  String get expression => '表达式';

  @override
  String get removeOutput => '删除输出';

  @override
  String get addOutput => '添加输出';

  @override
  String get calculate => '计算';

  @override
  String outputsEquivalent(Object count) {
    return '这 $count 个输出等价：每一行都相同。';
  }

  @override
  String get outputsDiffer => '输出不等价。高亮的行为不同之处。';

  @override
  String get minimalForms => '最简形式';

  @override
  String get variables => '变量';

  @override
  String get editableHint => '点按 f 的值可在 0、1 和 X（无关项）之间切换。';

  @override
  String get allZero => '全部为 0';

  @override
  String get allOne => '全部为 1';

  @override
  String get sopMinimal => '最简 SOP';

  @override
  String get posMinimal => '最简 POS';

  @override
  String get kmapShort => '卡诺图';

  @override
  String get circuit => '电路';

  @override
  String get numberSystems => '数制';

  @override
  String get tabConvert => '转换';

  @override
  String get tabOperate => '运算';

  @override
  String get baseBinary => '二进制';

  @override
  String get baseOctal => '八进制';

  @override
  String get baseDecimal => '十进制';

  @override
  String get baseHex => '十六进制';

  @override
  String numberIn(Object base) {
    return '$base数';
  }

  @override
  String get procedure => '过程';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → 十进制（按 $radix 的幂展开）';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return '十进制 → $base（除 $radix 取余）';
  }

  @override
  String get twosComplement => '补码';

  @override
  String bitsCount(Object count) {
    return '$count 位';
  }

  @override
  String twosNegative(Object value) {
    return '将 $value 的各位取反后加 1。';
  }

  @override
  String get twosPositive => '正数：符号位为 0。';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return '超出 $bits 位范围（$min 到 $max）。';
  }

  @override
  String get firstNumber => '第一个数';

  @override
  String get secondNumber => '第二个数';

  @override
  String get shiftPositions => '位数（十进制）';

  @override
  String remainderLine(Object value) {
    return '余数：$value';
  }

  @override
  String get bitwise => '按位';

  @override
  String copyValue(Object base) {
    return '复制$base';
  }

  @override
  String valueCopied(Object base) {
    return '已复制$base';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   余 $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return '余数从下往上读：$digits';
  }

  @override
  String get opAdd => '加法';

  @override
  String get opSubtract => '减法';

  @override
  String get opMultiply => '乘法';

  @override
  String get opDivide => '整除';

  @override
  String opBitwise(Object name) {
    return '按位 $name';
  }

  @override
  String get opShiftLeft => '左移';

  @override
  String get opShiftRight => '右移';

  @override
  String get historyClearTitle => '清空全部历史记录？';

  @override
  String get cannotUndo => '此操作无法撤销。';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get clearAll => '全部清除';

  @override
  String get historyEmpty => '你解过的表达式会显示在这里，并自动保存在手机上。';

  @override
  String get learn => '学习';

  @override
  String get logicGates => '逻辑门';

  @override
  String get gatesHint => '点按逻辑门查看其真值表。';

  @override
  String get booleanLaws => '布尔代数定律';

  @override
  String get lawsHint => '每条定律都附有可分步求解的例子。';

  @override
  String get notation => '支持的记号';

  @override
  String get tryIt => '试一试';

  @override
  String get constants => '常量';

  @override
  String get gateNotDesc => '将输入取反：1 变 0，0 变 1。';

  @override
  String get gateAndDesc => '仅当所有输入都为 1 时输出 1。';

  @override
  String get gateOrDesc => '至少一个输入为 1 时输出 1。';

  @override
  String get gateXorDesc => '输入不同时输出 1。';

  @override
  String get gateNandDesc => '与非。它是通用门：可以用它构建任何电路。';

  @override
  String get gateNorDesc => '或非。它也是通用门。';

  @override
  String get gateXnorDesc => '同或：输入相同时输出 1。';

  @override
  String get simulator => '仿真器';

  @override
  String get replaceBoardTitle => '替换画板？';

  @override
  String get replaceBoardBody => '仿真器中有已保存的电路。载入新电路会将其替换。';

  @override
  String get keep => '保留';

  @override
  String get replace => '替换';

  @override
  String get removeConnections => '移除其连线';

  @override
  String get deletePart => '删除元件';

  @override
  String get clearBoardTitle => '清空画板？';

  @override
  String get clearBoardBody => '将移除所有元件。';

  @override
  String get clear => '清空';

  @override
  String get partSwitch => '开关';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => '常量';

  @override
  String partGate(Object name) {
    return '$name 门';
  }

  @override
  String get howToUse => '使用方法';

  @override
  String get howToUseTitle => '如何使用仿真器';

  @override
  String get howToUseBody =>
      '• 从底部栏添加元件。\n• 拖动元件可移动它。\n• 先点按元件的输出（右侧），再点按一个输入（左侧）即可连接。\n• 点按已连接的输入可断开其连线。\n• 点按开关可切换其值。\n• 长按元件可修改输入数量或删除它。\n• 双指缩放，拖动背景可平移。\n\n画板会自动保存。';

  @override
  String get gotIt => '知道了';

  @override
  String get clearBoard => '清空画板';

  @override
  String get wireHint => '点按要连接导线的输入。';

  @override
  String get simulatorEmpty => '从底部栏添加开关、逻辑门和 LED 即可开始。';

  @override
  String addPart(Object name) {
    return '添加$name';
  }

  @override
  String get share => '分享';

  @override
  String get shareText => '以文本分享';

  @override
  String get shareImage => '以图片分享';

  @override
  String get shareFooter => '由 BoolLab 求解';

  @override
  String get shareError => '无法分享。';

  @override
  String get stepsHeading => '步骤';

  @override
  String get moreOptions => '更多选项';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get linkError => '无法打开链接。';
}
