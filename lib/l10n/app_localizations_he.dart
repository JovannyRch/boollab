// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'לפתור לוגיקה\nבלי לדלג על שלבים.';

  @override
  String get homeIntro => 'כתבו ביטוי והפכו אותו להסבר שאפשר באמת ללמוד ממנו.';

  @override
  String get expressionLabel => 'ביטוי בוליאני';

  @override
  String get opNegation => 'שלילה';

  @override
  String get opOpenParen => 'פתיחת סוגריים';

  @override
  String get opCloseParen => 'סגירת סוגריים';

  @override
  String get solveStepByStep => 'פתרון שלב אחר שלב';

  @override
  String get recent => 'אחרונים';

  @override
  String get tools => 'כלים';

  @override
  String get toolsIntro => 'כל מה שצריך כדי לתרגל ולבדוק את התרגילים שלכם.';

  @override
  String get toolSimplify => 'פישוט ביטויים';

  @override
  String get toolSimplifyDesc => 'חוקים שלב אחר שלב, SOP ו-POS מינימליים';

  @override
  String get toolKarnaugh => 'מפת קרנו';

  @override
  String get toolKarnaughDesc => 'קיבוץ ומזעור של 2 עד 5 משתנים';

  @override
  String get toolTruthTable => 'טבלת אמת';

  @override
  String get toolTruthTableDesc => 'כמה יציאות, שקילות וטבלה לעריכה';

  @override
  String get toolCircuits => 'מעגלים לוגיים';

  @override
  String get toolCircuitsDesc => 'רגיל, NAND בלבד או NOR בלבד, עם סימולציה';

  @override
  String get toolSimulator => 'סימולטור מעגלים';

  @override
  String get toolSimulatorDesc => 'בנו מעגל עם מתגים, שערים ונורות LED';

  @override
  String get toolNumbers => 'בסיסי ספירה';

  @override
  String get toolNumbersDesc => 'בינארי, אוקטלי, עשרוני, הקסדצימלי ופעולות';

  @override
  String get toolLearn => 'לימוד';

  @override
  String get toolLearnDesc => 'שערים, חוקים וסימון';

  @override
  String get history => 'היסטוריה';

  @override
  String get language => 'שפה';

  @override
  String get languageSystem => 'שפת המערכת';

  @override
  String get emptyMapTitle => 'יצירת מפה ריקה';

  @override
  String get emptyMapBody => 'בחרו כמה משתנים יהיו לפונקציה.';

  @override
  String variablesCount(Object count) {
    return '$count משתנים';
  }

  @override
  String get errorEmptyExpression => 'כתבו ביטוי.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'נתמכים עד $limit משתנים.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'סימן לא צפוי: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'סימן לא חוקי: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'יש סוגריים שלא נסגרו.';

  @override
  String get errorIncompleteExpression => 'הביטוי לא שלם.';

  @override
  String get errorMapVariables => 'מפת קרנו דורשת 2 עד 5 משתנים.';

  @override
  String get errorInvalidTerms =>
      'המינטרמים חייבים להיות תקינים ולא לחזור על עצמם.';

  @override
  String get errorEmptyNumber => 'כתבו מספר.';

  @override
  String errorInvalidDigit(Object digit) {
    return '\"$digit\" אינה ספרה חוקית בבסיס הזה.';
  }

  @override
  String get errorBitwiseNegative =>
      'פעולות על ביטים עובדות רק עם מספרים אי-שליליים.';

  @override
  String get errorDivisionByZero => 'אי אפשר לחלק באפס.';

  @override
  String get errorShiftTooLarge => 'ההזזה גדולה מדי.';

  @override
  String get errorAtLeastOneExpression => 'כתבו לפחות ביטוי אחד.';

  @override
  String get solution => 'פתרון';

  @override
  String get copyResult => 'העתקת התוצאה';

  @override
  String get resultCopied => 'התוצאה הועתקה';

  @override
  String get yourExpression => 'הביטוי שלכם';

  @override
  String get minimalSop => 'סכום מכפלות מינימלי (SOP)';

  @override
  String get minimalPos => 'מכפלת סכומים מינימלית (POS)';

  @override
  String get viewCircuit => 'הצגת המעגל הלוגי';

  @override
  String get lawSimplification => 'פישוט';

  @override
  String get lawsNone =>
      'אי אפשר לפשט את הביטוי יותר בעזרת חוקי האלגברה הבוליאנית.';

  @override
  String get lawsIntro => 'כל שלב מפעיל חוק אחד ומראה את החלק שמשתנה.';

  @override
  String get tabularMethod => 'השיטה הטבלאית (Quine–McCluskey)';

  @override
  String get tabularIntro => 'בודק את התוצאה בעזרת הצורה הקנונית והקבוצות.';

  @override
  String get truthTable => 'טבלת אמת';

  @override
  String verified(Object result, Object count) {
    return 'נבדק: f = $result תואם לביטוי שלכם בכל $count הצירופים.';
  }

  @override
  String get stepOriginal => 'הביטוי המקורי';

  @override
  String get stepEvaluate => 'חישוב הצירופים';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'הטבלה בודקת $count צירופים ושומרת את השורות שהיציאה שלהן היא $value.';
  }

  @override
  String get stepCanonical => 'בניית הצורה הקנונית';

  @override
  String stepGroup(Object index) {
    return 'פישוט קבוצה $index';
  }

  @override
  String get stepMinimal => 'תוצאה מינימלית';

  @override
  String get stepNoRedundant => 'לא נשארו קבוצות מיותרות.';

  @override
  String stepPosGroup(Object term) {
    return 'הקבוצה מבטלת את המשתנים שערכם משתנה ושומרת את $term.';
  }

  @override
  String get noteDistributive => 'פילוג';

  @override
  String get noteComplement => 'משלים';

  @override
  String get noteIdentity => 'זהות';

  @override
  String noteEliminated(Object variables) {
    return '$variables משנים ערך ומתבטלים לפי חוק המשלים';
  }

  @override
  String get noteUnique => 'אין צירוף אחר אפשרי.';

  @override
  String get lawConstantNegation => 'שלילת קבוע';

  @override
  String get lawAnnulment => 'איפוס';

  @override
  String get lawIdentity => 'זהות';

  @override
  String get lawXorConstant => 'XOR עם קבוע';

  @override
  String get lawDoubleNegation => 'שלילה כפולה';

  @override
  String get lawIdempotence => 'אידמפוטנטיות';

  @override
  String get lawXorSelf => 'XOR עם עצמו';

  @override
  String get lawComplement => 'משלים';

  @override
  String get lawAbsorption => 'בליעה';

  @override
  String get lawAdjacency => 'פילוג ומשלים';

  @override
  String get lawConsensus => 'קונצנזוס';

  @override
  String get lawDeMorgan => 'דה מורגן';

  @override
  String get lawXorNegation => 'שלילת XOR';

  @override
  String get lawXorDefinition => 'הגדרת XOR';

  @override
  String get lawDistributive => 'פילוג';

  @override
  String get lawMinimalCover =>
      'כיסוי מינימלי (קונצנזוס / אימפליקנטים ראשוניים)';

  @override
  String get lawCommutative => 'חילוף';

  @override
  String get lawAssociative => 'קיבוץ';

  @override
  String get karnaughMap => 'מפת קרנו';

  @override
  String get sopOnes => 'SOP · אחדות';

  @override
  String get posZeros => 'POS · אפסים';

  @override
  String get grayOrder => 'סדר Gray';

  @override
  String get kmapHint =>
      'הקישו על תא כדי לעבור בין 0, 1 ו-X (לא משנה). גם קצוות נגדיים הם שכנים.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'שורות $rows · עמודות $columns';
  }

  @override
  String get kmapSwipe => 'החליקו כדי לראות את כל 32 התאים';

  @override
  String get kmapWrapHint =>
      'אותו צבע בקצוות נגדיים פירושו שהקבוצה ממשיכה בצד השני.';

  @override
  String get kmapGroupsOnes => 'קבוצות מינימליות של אחדות';

  @override
  String get kmapGroupsZeros => 'קבוצות מינימליות של אפסים';

  @override
  String kmapNoGroups(Object result) {
    return 'אין צורך בקבוצות. הפונקציה המפושטת היא $result.';
  }

  @override
  String get result => 'תוצאה';

  @override
  String kmapCellHint(Object value) {
    return 'שינוי ל-$value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'מינטרם $minterm, $assignment, ערך $value';
  }

  @override
  String get kmapDontCare => 'X, לא משנה';

  @override
  String kmapCellGroups(Object groups) {
    return 'קבוצות $groups';
  }

  @override
  String get logicCircuit => 'מעגל לוגי';

  @override
  String get circuitCommon => 'רגיל';

  @override
  String get circuitNandOnly => 'NAND בלבד';

  @override
  String get circuitNorOnly => 'NOR בלבד';

  @override
  String get circuitSimplified => 'מפושט';

  @override
  String get circuitOriginal => 'מקורי';

  @override
  String get circuitCommonSimplifiedDesc =>
      'סכום מכפלות מינימלי עם AND, OR ו-NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'שומר על מבנה הביטוי כפי שכתבתם אותו.';

  @override
  String get circuitNandDesc =>
      'צורת NAND–NAND: סכום המכפלות המינימלי עם סוג שער אחד בלבד.';

  @override
  String get circuitNorDesc =>
      'צורת NOR–NOR: מכפלת הסכומים המינימלית עם סוג שער אחד בלבד.';

  @override
  String get circuitZoomHint =>
      'צבטו כדי לשנות את הזום. הקישו על כניסה כדי לשנות את ערכה.';

  @override
  String get statGates => 'שערים';

  @override
  String get statInputs => 'כניסות';

  @override
  String get statOutput => 'יציאה';

  @override
  String get editInSimulator => 'עריכה בסימולטור';

  @override
  String get inputs => 'כניסות';

  @override
  String get tabExpressions => 'ביטויים';

  @override
  String get tabEditable => 'טבלה לעריכה';

  @override
  String outputLabel(Object index) {
    return 'יציאה f$index';
  }

  @override
  String get expression => 'ביטוי';

  @override
  String get removeOutput => 'הסרת יציאה';

  @override
  String get addOutput => 'הוספת יציאה';

  @override
  String get calculate => 'חישוב';

  @override
  String outputsEquivalent(Object count) {
    return '$count היציאות שקולות: הן תואמות בכל השורות.';
  }

  @override
  String get outputsDiffer =>
      'היציאות אינן שקולות. השורות המודגשות הן השורות שבהן הן שונות.';

  @override
  String get minimalForms => 'צורות מינימליות';

  @override
  String get variables => 'משתנים';

  @override
  String get editableHint =>
      'הקישו על ערך של f כדי לעבור בין 0, 1 ו-X (לא משנה).';

  @override
  String get allZero => 'הכול 0';

  @override
  String get allOne => 'הכול 1';

  @override
  String get sopMinimal => 'SOP מינימלי';

  @override
  String get posMinimal => 'POS מינימלי';

  @override
  String get kmapShort => 'מפת K';

  @override
  String get circuit => 'מעגל';

  @override
  String get numberSystems => 'בסיסי ספירה';

  @override
  String get tabConvert => 'המרה';

  @override
  String get tabOperate => 'פעולות';

  @override
  String get baseBinary => 'בינארי';

  @override
  String get baseOctal => 'אוקטלי';

  @override
  String get baseDecimal => 'עשרוני';

  @override
  String get baseHex => 'הקסדצימלי';

  @override
  String numberIn(Object base) {
    return 'מספר ($base)';
  }

  @override
  String get procedure => 'דרך הפתרון';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → עשרוני (חזקות של $radix)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'עשרוני → $base (חלוקה ב-$radix)';
  }

  @override
  String get twosComplement => 'משלים ל-2';

  @override
  String bitsCount(Object count) {
    return '$count ביטים';
  }

  @override
  String twosNegative(Object value) {
    return 'הופכים את הביטים של $value ומוסיפים 1.';
  }

  @override
  String get twosPositive => 'חיובי: ביט הסימן הוא 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'לא נכנס ב-$bits ביטים (טווח $min עד $max).';
  }

  @override
  String get firstNumber => 'מספר ראשון';

  @override
  String get secondNumber => 'מספר שני';

  @override
  String get shiftPositions => 'מקומות (עשרוני)';

  @override
  String remainderLine(Object value) {
    return 'שארית: $value';
  }

  @override
  String get bitwise => 'ביט אחר ביט';

  @override
  String copyValue(Object base) {
    return 'העתקת $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base הועתק';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   שארית $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'שאריות מלמטה למעלה: $digits';
  }

  @override
  String get opAdd => 'חיבור';

  @override
  String get opSubtract => 'חיסור';

  @override
  String get opMultiply => 'כפל';

  @override
  String get opDivide => 'חילוק שלמים';

  @override
  String opBitwise(Object name) {
    return '$name לפי ביטים';
  }

  @override
  String get opShiftLeft => 'הזזה שמאלה';

  @override
  String get opShiftRight => 'הזזה ימינה';

  @override
  String get historyClearTitle => 'למחוק את כל ההיסטוריה?';

  @override
  String get cannotUndo => 'אי אפשר לבטל את הפעולה.';

  @override
  String get cancel => 'ביטול';

  @override
  String get delete => 'מחיקה';

  @override
  String get clearAll => 'מחיקת הכול';

  @override
  String get historyEmpty =>
      'הביטויים שתפתרו יופיעו כאן. הם נשמרים אוטומטית בטלפון שלכם.';

  @override
  String get learn => 'לימוד';

  @override
  String get logicGates => 'שערים לוגיים';

  @override
  String get gatesHint => 'הקישו על שער כדי לראות את טבלת האמת שלו.';

  @override
  String get booleanLaws => 'חוקי האלגברה הבוליאנית';

  @override
  String get lawsHint => 'לכל חוק יש דוגמה שאפשר לפתור שלב אחר שלב.';

  @override
  String get notation => 'סימון נתמך';

  @override
  String get tryIt => 'לנסות';

  @override
  String get constants => 'קבועים';

  @override
  String get gateNotDesc => 'הופך את הכניסה: 1 הופך ל-0 ו-0 הופך ל-1.';

  @override
  String get gateAndDesc => 'מוציא 1 רק אם כל הכניסות שלו הן 1.';

  @override
  String get gateOrDesc => 'מוציא 1 אם לפחות כניסה אחת היא 1.';

  @override
  String get gateXorDesc => 'מוציא 1 כשהכניסות שונות.';

  @override
  String get gateNandDesc =>
      'AND שלילי. הוא אוניברסלי: אפשר לבנות איתו כל מעגל.';

  @override
  String get gateNorDesc => 'OR שלילי. גם הוא אוניברסלי.';

  @override
  String get gateXnorDesc => 'XOR שלילי: מוציא 1 כשהכניסות שוות.';

  @override
  String get simulator => 'סימולטור';

  @override
  String get replaceBoardTitle => 'להחליף את הלוח?';

  @override
  String get replaceBoardBody =>
      'בסימולטור יש מעגל שמור. טעינת המעגל החדש תחליף אותו.';

  @override
  String get keep => 'השארה';

  @override
  String get replace => 'החלפה';

  @override
  String get removeConnections => 'הסרת החיבורים שלו';

  @override
  String get deletePart => 'מחיקת רכיב';

  @override
  String get clearBoardTitle => 'לנקות את הלוח?';

  @override
  String get clearBoardBody => 'כל הרכיבים יוסרו.';

  @override
  String get clear => 'ניקוי';

  @override
  String get partSwitch => 'מתג';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'קבוע';

  @override
  String partGate(Object name) {
    return 'שער $name';
  }

  @override
  String get howToUse => 'איך משתמשים';

  @override
  String get howToUseTitle => 'איך משתמשים בסימולטור';

  @override
  String get howToUseBody =>
      '• הוסיפו רכיבים מהסרגל התחתון.\n• גררו רכיב כדי להזיז אותו.\n• הקישו על היציאה של רכיב (מימין) ואז על כניסה (משמאל) כדי לחבר ביניהן.\n• הקישו על כניסה מחוברת כדי לשחרר את החוט שלה.\n• הקישו על מתג כדי לשנות את ערכו.\n• לחיצה ארוכה על רכיב מאפשרת לשנות את הכניסות שלו או למחוק אותו.\n• צבטו כדי לשנות את הזום, וגררו את הרקע כדי לזוז.\n\nהלוח נשמר אוטומטית.';

  @override
  String get gotIt => 'הבנתי';

  @override
  String get clearBoard => 'ניקוי הלוח';

  @override
  String get wireHint => 'הקישו על הכניסה שאליה רוצים לחבר את החוט.';

  @override
  String get simulatorEmpty =>
      'כדי להתחיל, הוסיפו מתגים, שערים ונורת LED מהסרגל התחתון.';

  @override
  String addPart(Object name) {
    return 'הוספת $name';
  }

  @override
  String get share => 'שיתוף';

  @override
  String get shareText => 'שיתוף כטקסט';

  @override
  String get shareImage => 'שיתוף כתמונה';

  @override
  String get shareFooter => 'נפתר עם BoolLab';

  @override
  String get shareError => 'השיתוף נכשל.';

  @override
  String get stepsHeading => 'שלבים';

  @override
  String get moreOptions => 'אפשרויות נוספות';

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String get linkError => 'לא ניתן לפתוח את הקישור.';
}
