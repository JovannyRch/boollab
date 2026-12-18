// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => '논리 문제를\n단계 하나 빠짐없이.';

  @override
  String get homeIntro => '식을 입력하면 실제로 공부할 수 있는 풀이로 바꿔 드려요.';

  @override
  String get expressionLabel => '불 식';

  @override
  String get opNegation => '부정';

  @override
  String get opOpenParen => '여는 괄호';

  @override
  String get opCloseParen => '닫는 괄호';

  @override
  String get solveStepByStep => '단계별로 풀기';

  @override
  String get recent => '최근';

  @override
  String get tools => '도구';

  @override
  String get toolsIntro => '연습하고 풀이를 확인하는 데 필요한 모든 것.';

  @override
  String get toolSimplify => '식 간소화';

  @override
  String get toolSimplifyDesc => '단계별 법칙 적용, 최소 SOP와 POS';

  @override
  String get toolKarnaugh => '카르노 맵';

  @override
  String get toolKarnaughDesc => '2~5개 변수를 묶어서 최소화';

  @override
  String get toolTruthTable => '진리표';

  @override
  String get toolTruthTableDesc => '다중 출력, 등가 확인, 편집 가능한 표';

  @override
  String get toolCircuits => '논리 회로';

  @override
  String get toolCircuitsDesc => '기본, NAND 전용, NOR 전용, 시뮬레이션 지원';

  @override
  String get toolSimulator => '회로 시뮬레이터';

  @override
  String get toolSimulatorDesc => '스위치, 게이트, LED로 회로를 만들어 보세요';

  @override
  String get toolNumbers => '진법';

  @override
  String get toolNumbersDesc => '2진수, 8진수, 10진수, 16진수와 연산';

  @override
  String get toolLearn => '학습';

  @override
  String get toolLearnDesc => '게이트, 법칙, 표기법';

  @override
  String get history => '기록';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '시스템 언어';

  @override
  String get emptyMapTitle => '빈 카르노 맵 만들기';

  @override
  String get emptyMapBody => '함수의 변수 개수를 선택하세요.';

  @override
  String variablesCount(Object count) {
    return '변수 $count개';
  }

  @override
  String get errorEmptyExpression => '식을 입력하세요.';

  @override
  String errorTooManyVariables(Object limit) {
    return '변수는 최대 $limit개까지 지원해요.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return '예상치 못한 기호: $symbol';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return '잘못된 기호: $symbol';
  }

  @override
  String get errorMissingParenthesis => '닫히지 않은 괄호가 있어요.';

  @override
  String get errorIncompleteExpression => '식이 완전하지 않아요.';

  @override
  String get errorMapVariables => '카르노 맵에는 변수가 2~5개 필요해요.';

  @override
  String get errorInvalidTerms => '최소항은 유효해야 하며 중복될 수 없어요.';

  @override
  String get errorEmptyNumber => '수를 입력하세요.';

  @override
  String errorInvalidDigit(Object digit) {
    return '‘$digit’은(는) 이 진법에서 쓸 수 없는 숫자예요.';
  }

  @override
  String get errorBitwiseNegative => '비트 연산에는 음수가 아닌 수를 사용하세요.';

  @override
  String get errorDivisionByZero => '0으로 나눌 수 없어요.';

  @override
  String get errorShiftTooLarge => '시프트 값이 너무 커요.';

  @override
  String get errorAtLeastOneExpression => '식을 하나 이상 입력하세요.';

  @override
  String get solution => '풀이';

  @override
  String get copyResult => '결과 복사';

  @override
  String get resultCopied => '결과를 복사했어요';

  @override
  String get yourExpression => '입력한 식';

  @override
  String get minimalSop => '최소 곱의 합(SOP)';

  @override
  String get minimalPos => '최소 합의 곱(POS)';

  @override
  String get viewCircuit => '논리 회로 보기';

  @override
  String get lawSimplification => '간소화';

  @override
  String get lawsNone => '이 식은 불 대수 법칙으로 더 이상 간소화할 수 없어요.';

  @override
  String get lawsIntro => '각 단계마다 법칙 하나를 적용하고 바뀌는 부분을 보여 줘요.';

  @override
  String get tabularMethod => '도표법(Quine–McCluskey)';

  @override
  String get tabularIntro => '표준형과 묶음으로 결과를 검증해요.';

  @override
  String get truthTable => '진리표';

  @override
  String verified(Object result, Object count) {
    return '검증 완료: f = $result은(는) $count가지 조합 모두에서 입력한 식과 같아요.';
  }

  @override
  String get stepOriginal => '원래 식';

  @override
  String get stepEvaluate => '조합 계산';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return '표에서 $count가지 조합을 확인하고 출력이 $value인 행만 남겨요.';
  }

  @override
  String get stepCanonical => '표준형 만들기';

  @override
  String stepGroup(Object index) {
    return '묶음 $index 간소화';
  }

  @override
  String get stepMinimal => '최소 결과';

  @override
  String get stepNoRedundant => '중복된 묶음이 더 이상 없어요.';

  @override
  String stepPosGroup(Object term) {
    return '묶음에서 바뀌는 변수는 소거되고 $term이(가) 남아요.';
  }

  @override
  String get noteDistributive => '분배 법칙';

  @override
  String get noteComplement => '보수 법칙';

  @override
  String get noteIdentity => '항등 법칙';

  @override
  String noteEliminated(Object variables) {
    return '$variables은(는) 바뀌므로 보수 법칙으로 소거';
  }

  @override
  String get noteUnique => '다른 조합은 없어요.';

  @override
  String get lawConstantNegation => '상수의 부정';

  @override
  String get lawAnnulment => '지배 법칙';

  @override
  String get lawIdentity => '항등 법칙';

  @override
  String get lawXorConstant => '상수와의 XOR';

  @override
  String get lawDoubleNegation => '이중 부정';

  @override
  String get lawIdempotence => '멱등 법칙';

  @override
  String get lawXorSelf => '자기 자신과의 XOR';

  @override
  String get lawComplement => '보수 법칙';

  @override
  String get lawAbsorption => '흡수 법칙';

  @override
  String get lawAdjacency => '분배 법칙과 보수 법칙';

  @override
  String get lawConsensus => '합의 정리';

  @override
  String get lawDeMorgan => '드모르간 법칙';

  @override
  String get lawXorNegation => 'XOR의 부정';

  @override
  String get lawXorDefinition => 'XOR의 정의';

  @override
  String get lawDistributive => '분배 법칙';

  @override
  String get lawMinimalCover => '최소 피복(합의 / 주항)';

  @override
  String get lawCommutative => '교환 법칙';

  @override
  String get lawAssociative => '결합 법칙';

  @override
  String get karnaughMap => '카르노 맵';

  @override
  String get sopOnes => 'SOP · 1 묶기';

  @override
  String get posZeros => 'POS · 0 묶기';

  @override
  String get grayOrder => '그레이 코드 순서';

  @override
  String get kmapHint => '칸을 탭하면 0, 1, X(무관)로 바뀌어요. 마주 보는 가장자리도 서로 인접해요.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return '행 $rows · 열 $columns';
  }

  @override
  String get kmapSwipe => '밀어서 32칸 모두 보기';

  @override
  String get kmapWrapHint => '마주 보는 가장자리의 색이 같으면 묶음이 반대편으로 이어져요.';

  @override
  String get kmapGroupsOnes => '1의 최소 묶음';

  @override
  String get kmapGroupsZeros => '0의 최소 묶음';

  @override
  String kmapNoGroups(Object result) {
    return '묶음이 필요 없어요. 간소화된 함수는 $result예요.';
  }

  @override
  String get result => '결과';

  @override
  String kmapCellHint(Object value) {
    return '$value(으)로 변경';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return '최소항 $minterm, $assignment, 값 $value';
  }

  @override
  String get kmapDontCare => 'X, 무관';

  @override
  String kmapCellGroups(Object groups) {
    return '묶음 $groups';
  }

  @override
  String get logicCircuit => '논리 회로';

  @override
  String get circuitCommon => '기본';

  @override
  String get circuitNandOnly => 'NAND 전용';

  @override
  String get circuitNorOnly => 'NOR 전용';

  @override
  String get circuitSimplified => '간소화';

  @override
  String get circuitOriginal => '원래 식';

  @override
  String get circuitCommonSimplifiedDesc => 'AND, OR, NOT으로 만든 최소 곱의 합이에요.';

  @override
  String get circuitCommonOriginalDesc => '입력한 식의 구조를 그대로 따라요.';

  @override
  String get circuitNandDesc => 'NAND–NAND 형식: 한 종류의 게이트만으로 만든 최소 곱의 합이에요.';

  @override
  String get circuitNorDesc => 'NOR–NOR 형식: 한 종류의 게이트만으로 만든 최소 합의 곱이에요.';

  @override
  String get circuitZoomHint => '두 손가락으로 확대/축소하세요. 입력을 탭하면 값이 바뀌어요.';

  @override
  String get statGates => '게이트';

  @override
  String get statInputs => '입력';

  @override
  String get statOutput => '출력';

  @override
  String get editInSimulator => '시뮬레이터에서 편집';

  @override
  String get inputs => '입력';

  @override
  String get tabExpressions => '식';

  @override
  String get tabEditable => '편집 가능한 표';

  @override
  String outputLabel(Object index) {
    return '출력 f$index';
  }

  @override
  String get expression => '식';

  @override
  String get removeOutput => '출력 삭제';

  @override
  String get addOutput => '출력 추가';

  @override
  String get calculate => '계산';

  @override
  String outputsEquivalent(Object count) {
    return '출력 $count개가 등가예요: 모든 행에서 같아요.';
  }

  @override
  String get outputsDiffer => '출력이 등가가 아니에요. 강조된 행이 다른 부분이에요.';

  @override
  String get minimalForms => '최소형';

  @override
  String get variables => '변수';

  @override
  String get editableHint => 'f의 값을 탭하면 0, 1, X(무관)로 바뀌어요.';

  @override
  String get allZero => '모두 0';

  @override
  String get allOne => '모두 1';

  @override
  String get sopMinimal => '최소 SOP';

  @override
  String get posMinimal => '최소 POS';

  @override
  String get kmapShort => 'K-맵';

  @override
  String get circuit => '회로';

  @override
  String get numberSystems => '진법';

  @override
  String get tabConvert => '변환';

  @override
  String get tabOperate => '연산';

  @override
  String get baseBinary => '2진수';

  @override
  String get baseOctal => '8진수';

  @override
  String get baseDecimal => '10진수';

  @override
  String get baseHex => '16진수';

  @override
  String numberIn(Object base) {
    return '$base';
  }

  @override
  String get procedure => '풀이 과정';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → 10진수($radix의 거듭제곱)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return '10진수 → $base($radix(으)로 나누기)';
  }

  @override
  String get twosComplement => '2의 보수';

  @override
  String bitsCount(Object count) {
    return '$count비트';
  }

  @override
  String twosNegative(Object value) {
    return '$value의 비트를 반전하고 1을 더해요.';
  }

  @override
  String get twosPositive => '양수: 부호 비트는 0이에요.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return '$bits비트에 들어가지 않아요(범위 $min~$max).';
  }

  @override
  String get firstNumber => '첫 번째 수';

  @override
  String get secondNumber => '두 번째 수';

  @override
  String get shiftPositions => '자리 수(10진수)';

  @override
  String remainderLine(Object value) {
    return '나머지: $value';
  }

  @override
  String get bitwise => '비트 단위';

  @override
  String copyValue(Object base) {
    return '$base 복사';
  }

  @override
  String valueCopied(Object base) {
    return '$base을(를) 복사했어요';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   나머지 $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return '나머지를 아래에서 위로: $digits';
  }

  @override
  String get opAdd => '덧셈';

  @override
  String get opSubtract => '뺄셈';

  @override
  String get opMultiply => '곱셈';

  @override
  String get opDivide => '정수 나눗셈';

  @override
  String opBitwise(Object name) {
    return '비트 단위 $name';
  }

  @override
  String get opShiftLeft => '왼쪽 시프트';

  @override
  String get opShiftRight => '오른쪽 시프트';

  @override
  String get historyClearTitle => '기록을 모두 지울까요?';

  @override
  String get cannotUndo => '이 작업은 되돌릴 수 없어요.';

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String get clearAll => '모두 지우기';

  @override
  String get historyEmpty => '푼 식이 여기에 표시돼요. 휴대폰에 자동으로 저장돼요.';

  @override
  String get learn => '학습';

  @override
  String get logicGates => '논리 게이트';

  @override
  String get gatesHint => '게이트를 탭하면 진리표를 볼 수 있어요.';

  @override
  String get booleanLaws => '불 대수 법칙';

  @override
  String get lawsHint => '법칙마다 단계별로 풀어 볼 수 있는 예제가 있어요.';

  @override
  String get notation => '지원하는 표기법';

  @override
  String get tryIt => '해 보기';

  @override
  String get constants => '상수';

  @override
  String get gateNotDesc => '입력을 반전해요: 1은 0이 되고 0은 1이 돼요.';

  @override
  String get gateAndDesc => '모든 입력이 1일 때만 1을 출력해요.';

  @override
  String get gateOrDesc => '입력 중 하나라도 1이면 1을 출력해요.';

  @override
  String get gateXorDesc => '입력이 서로 다르면 1을 출력해요.';

  @override
  String get gateNandDesc => 'AND의 부정이에요. 범용 게이트라서 이것만으로 모든 회로를 만들 수 있어요.';

  @override
  String get gateNorDesc => 'OR의 부정이에요. 이것도 범용 게이트예요.';

  @override
  String get gateXnorDesc => 'XOR의 부정: 입력이 같으면 1을 출력해요.';

  @override
  String get simulator => '시뮬레이터';

  @override
  String get replaceBoardTitle => '보드를 교체할까요?';

  @override
  String get replaceBoardBody => '시뮬레이터에 저장된 회로가 있어요. 새 회로를 불러오면 기존 회로가 대체돼요.';

  @override
  String get keep => '유지';

  @override
  String get replace => '교체';

  @override
  String get removeConnections => '연결 제거';

  @override
  String get deletePart => '부품 삭제';

  @override
  String get clearBoardTitle => '보드를 비울까요?';

  @override
  String get clearBoardBody => '모든 부품이 제거돼요.';

  @override
  String get clear => '비우기';

  @override
  String get partSwitch => '스위치';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => '상수';

  @override
  String partGate(Object name) {
    return '$name 게이트';
  }

  @override
  String get howToUse => '사용 방법';

  @override
  String get howToUseTitle => '시뮬레이터 사용 방법';

  @override
  String get howToUseBody =>
      '• 아래쪽 바에서 부품을 추가하세요.\n• 부품을 드래그해서 옮기세요.\n• 부품의 출력(오른쪽)을 탭한 다음 입력(왼쪽)을 탭하면 연결돼요.\n• 연결된 입력을 탭하면 전선이 풀려요.\n• 스위치를 탭하면 값이 바뀌어요.\n• 부품을 길게 누르면 입력 수를 바꾸거나 삭제할 수 있어요.\n• 두 손가락으로 확대/축소하고 배경을 드래그해서 이동하세요.\n\n보드는 자동으로 저장돼요.';

  @override
  String get gotIt => '확인';

  @override
  String get clearBoard => '보드 비우기';

  @override
  String get wireHint => '전선을 연결할 입력을 탭하세요.';

  @override
  String get simulatorEmpty => '아래쪽 바에서 스위치, 게이트, LED를 추가해 시작하세요.';

  @override
  String addPart(Object name) {
    return '$name 추가';
  }

  @override
  String get share => '공유';

  @override
  String get shareText => '텍스트로 공유';

  @override
  String get shareImage => '이미지로 공유';

  @override
  String get shareFooter => 'BoolLab으로 풀었어요';

  @override
  String get shareError => '공유할 수 없어요.';

  @override
  String get stepsHeading => '단계';

  @override
  String get moreOptions => '옵션 더보기';

  @override
  String get privacyPolicy => '개인정보처리방침';

  @override
  String get linkError => '링크를 열 수 없어요.';
}
