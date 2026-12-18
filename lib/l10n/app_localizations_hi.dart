// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'कोई स्टेप छोड़े बिना\nलॉजिक हल करो।';

  @override
  String get homeIntro =>
      'एक एक्सप्रेशन लिखो और उसे ऐसी व्याख्या में बदलो जिसे तुम सच में पढ़ सको।';

  @override
  String get expressionLabel => 'बूलियन एक्सप्रेशन';

  @override
  String get opNegation => 'नेगेशन';

  @override
  String get opOpenParen => 'कोष्ठक खोलो';

  @override
  String get opCloseParen => 'कोष्ठक बंद करो';

  @override
  String get solveStepByStep => 'स्टेप बाय स्टेप हल करो';

  @override
  String get recent => 'हाल के';

  @override
  String get tools => 'टूल्स';

  @override
  String get toolsIntro => 'अभ्यास करने और अपने सवाल जाँचने के लिए सब कुछ।';

  @override
  String get toolSimplify => 'एक्सप्रेशन सरल करो';

  @override
  String get toolSimplifyDesc => 'स्टेप बाय स्टेप नियम, मिनिमल SOP और POS';

  @override
  String get toolKarnaugh => 'Karnaugh मैप';

  @override
  String get toolKarnaughDesc => '2 से 5 वेरिएबल को ग्रुप और मिनिमाइज़ करो';

  @override
  String get toolTruthTable => 'ट्रुथ टेबल';

  @override
  String get toolTruthTableDesc => 'कई आउटपुट, इक्विवेलेंस और एडिटेबल टेबल';

  @override
  String get toolCircuits => 'लॉजिक सर्किट';

  @override
  String get toolCircuitsDesc =>
      'सामान्य, सिर्फ़ NAND या सिर्फ़ NOR, सिमुलेशन के साथ';

  @override
  String get toolSimulator => 'सर्किट सिम्युलेटर';

  @override
  String get toolSimulatorDesc => 'स्विच, गेट और LED से अपना सर्किट बनाओ';

  @override
  String get toolNumbers => 'नंबर सिस्टम';

  @override
  String get toolNumbersDesc => 'बाइनरी, ऑक्टल, डेसिमल, हेक्साडेसिमल और ऑपरेशन';

  @override
  String get toolLearn => 'सीखो';

  @override
  String get toolLearnDesc => 'गेट, नियम और नोटेशन';

  @override
  String get history => 'इतिहास';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम की भाषा';

  @override
  String get emptyMapTitle => 'खाली मैप बनाओ';

  @override
  String get emptyMapBody => 'चुनो कि फ़ंक्शन में कितने वेरिएबल होंगे।';

  @override
  String variablesCount(Object count) {
    return '$count वेरिएबल';
  }

  @override
  String get errorEmptyExpression => 'एक एक्सप्रेशन लिखो।';

  @override
  String errorTooManyVariables(Object limit) {
    return 'ज़्यादा से ज़्यादा $limit वेरिएबल चलते हैं।';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'अनपेक्षित चिह्न: $symbol।';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'अमान्य चिह्न: $symbol।';
  }

  @override
  String get errorMissingParenthesis => 'एक कोष्ठक बंद नहीं हुआ है।';

  @override
  String get errorIncompleteExpression => 'एक्सप्रेशन अधूरा है।';

  @override
  String get errorMapVariables => 'Karnaugh मैप के लिए 2 से 5 वेरिएबल चाहिए।';

  @override
  String get errorInvalidTerms =>
      'मिनटर्म मान्य होने चाहिए और दोहराए नहीं जाने चाहिए।';

  @override
  String get errorEmptyNumber => 'एक संख्या लिखो।';

  @override
  String errorInvalidDigit(Object digit) {
    return '“$digit” इस बेस में मान्य अंक नहीं है।';
  }

  @override
  String get errorBitwiseNegative =>
      'बिटवाइज़ ऑपरेशन में सिर्फ़ गैर-ऋणात्मक संख्याएँ चलती हैं।';

  @override
  String get errorDivisionByZero => 'शून्य से भाग नहीं दे सकते।';

  @override
  String get errorShiftTooLarge => 'शिफ़्ट बहुत बड़ा है।';

  @override
  String get errorAtLeastOneExpression => 'कम से कम एक एक्सप्रेशन लिखो।';

  @override
  String get solution => 'हल';

  @override
  String get copyResult => 'परिणाम कॉपी करो';

  @override
  String get resultCopied => 'परिणाम कॉपी हो गया';

  @override
  String get yourExpression => 'तुम्हारा एक्सप्रेशन';

  @override
  String get minimalSop => 'मिनिमल सम ऑफ़ प्रोडक्ट्स (SOP)';

  @override
  String get minimalPos => 'मिनिमल प्रोडक्ट ऑफ़ सम्स (POS)';

  @override
  String get viewCircuit => 'लॉजिक सर्किट देखो';

  @override
  String get lawSimplification => 'सरलीकरण';

  @override
  String get lawsNone =>
      'बूलियन बीजगणित के नियमों से इस एक्सप्रेशन को और सरल नहीं किया जा सकता।';

  @override
  String get lawsIntro =>
      'हर स्टेप एक नियम लगाता है और बदलने वाला हिस्सा दिखाता है।';

  @override
  String get tabularMethod => 'टेबुलर विधि (Quine–McCluskey)';

  @override
  String get tabularIntro => 'कैनोनिकल फ़ॉर्म और ग्रुप से परिणाम जाँचता है।';

  @override
  String get truthTable => 'ट्रुथ टेबल';

  @override
  String verified(Object result, Object count) {
    return 'जाँचा गया: f = $result सभी $count कॉम्बिनेशन में तुम्हारे एक्सप्रेशन से मेल खाता है।';
  }

  @override
  String get stepOriginal => 'मूल एक्सप्रेशन';

  @override
  String get stepEvaluate => 'कॉम्बिनेशन का मान निकालो';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'टेबल $count कॉम्बिनेशन आज़माती है और वे पंक्तियाँ रखती है जिनका आउटपुट $value है।';
  }

  @override
  String get stepCanonical => 'कैनोनिकल फ़ॉर्म बनाओ';

  @override
  String stepGroup(Object index) {
    return 'ग्रुप $index सरल करो';
  }

  @override
  String get stepMinimal => 'मिनिमल परिणाम';

  @override
  String get stepNoRedundant => 'कोई रिडंडेंट ग्रुप नहीं बचा।';

  @override
  String stepPosGroup(Object term) {
    return 'ग्रुप बदलने वाले वेरिएबल हटा देता है और $term रखता है।';
  }

  @override
  String get noteDistributive => 'डिस्ट्रीब्यूटिव';

  @override
  String get noteComplement => 'कॉम्प्लिमेंट';

  @override
  String get noteIdentity => 'आइडेंटिटी';

  @override
  String noteEliminated(Object variables) {
    return '$variables बदलते हैं और कॉम्प्लिमेंट से कट जाते हैं';
  }

  @override
  String get noteUnique => 'कोई और कॉम्बिनेशन संभव नहीं।';

  @override
  String get lawConstantNegation => 'कॉन्स्टेंट का नेगेशन';

  @override
  String get lawAnnulment => 'नल नियम';

  @override
  String get lawIdentity => 'आइडेंटिटी नियम';

  @override
  String get lawXorConstant => 'कॉन्स्टेंट के साथ XOR';

  @override
  String get lawDoubleNegation => 'डबल नेगेशन';

  @override
  String get lawIdempotence => 'आइडेम्पोटेंट नियम';

  @override
  String get lawXorSelf => 'खुद के साथ XOR';

  @override
  String get lawComplement => 'कॉम्प्लिमेंट नियम';

  @override
  String get lawAbsorption => 'एब्ज़ॉर्प्शन नियम';

  @override
  String get lawAdjacency => 'डिस्ट्रीब्यूटिव और कॉम्प्लिमेंट';

  @override
  String get lawConsensus => 'कंसेंसस प्रमेय';

  @override
  String get lawDeMorgan => 'डी मॉर्गन नियम';

  @override
  String get lawXorNegation => 'XOR का नेगेशन';

  @override
  String get lawXorDefinition => 'XOR की परिभाषा';

  @override
  String get lawDistributive => 'डिस्ट्रीब्यूटिव नियम';

  @override
  String get lawMinimalCover => 'मिनिमल कवर (कंसेंसस / प्राइम इम्प्लिकेंट)';

  @override
  String get lawCommutative => 'कम्यूटेटिव नियम';

  @override
  String get lawAssociative => 'एसोसिएटिव नियम';

  @override
  String get karnaughMap => 'Karnaugh मैप';

  @override
  String get sopOnes => 'SOP · 1 वाले';

  @override
  String get posZeros => 'POS · 0 वाले';

  @override
  String get grayOrder => 'Gray कोड क्रम';

  @override
  String get kmapHint =>
      '0, 1 और X (डोंट केयर) के बीच बदलने के लिए सेल पर टैप करो। आमने-सामने के किनारे भी पड़ोसी होते हैं।';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'पंक्तियाँ $rows · कॉलम $columns';
  }

  @override
  String get kmapSwipe => 'सभी 32 सेल देखने के लिए स्वाइप करो';

  @override
  String get kmapWrapHint =>
      'आमने-सामने के किनारों पर एक ही रंग का मतलब है कि ग्रुप दूसरी तरफ़ जारी है।';

  @override
  String get kmapGroupsOnes => '1 के मिनिमल ग्रुप';

  @override
  String get kmapGroupsZeros => '0 के मिनिमल ग्रुप';

  @override
  String kmapNoGroups(Object result) {
    return 'किसी ग्रुप की ज़रूरत नहीं। सरल फ़ंक्शन $result है।';
  }

  @override
  String get result => 'परिणाम';

  @override
  String kmapCellHint(Object value) {
    return '$value में बदलो';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'मिनटर्म $minterm, $assignment, मान $value';
  }

  @override
  String get kmapDontCare => 'X, डोंट केयर';

  @override
  String kmapCellGroups(Object groups) {
    return 'ग्रुप $groups';
  }

  @override
  String get logicCircuit => 'लॉजिक सर्किट';

  @override
  String get circuitCommon => 'सामान्य';

  @override
  String get circuitNandOnly => 'सिर्फ़ NAND';

  @override
  String get circuitNorOnly => 'सिर्फ़ NOR';

  @override
  String get circuitSimplified => 'सरलीकृत';

  @override
  String get circuitOriginal => 'मूल';

  @override
  String get circuitCommonSimplifiedDesc =>
      'AND, OR और NOT से मिनिमल सम ऑफ़ प्रोडक्ट्स।';

  @override
  String get circuitCommonOriginalDesc =>
      'एक्सप्रेशन की संरचना वैसी ही रखता है जैसी तुमने लिखी।';

  @override
  String get circuitNandDesc =>
      'NAND–NAND रूप: सिर्फ़ एक तरह के गेट से मिनिमल सम ऑफ़ प्रोडक्ट्स।';

  @override
  String get circuitNorDesc =>
      'NOR–NOR रूप: सिर्फ़ एक तरह के गेट से मिनिमल प्रोडक्ट ऑफ़ सम्स।';

  @override
  String get circuitZoomHint =>
      'ज़ूम करने के लिए पिंच करो। किसी इनपुट का मान बदलने के लिए उस पर टैप करो।';

  @override
  String get statGates => 'गेट';

  @override
  String get statInputs => 'इनपुट';

  @override
  String get statOutput => 'आउटपुट';

  @override
  String get editInSimulator => 'सिम्युलेटर में एडिट करो';

  @override
  String get inputs => 'इनपुट';

  @override
  String get tabExpressions => 'एक्सप्रेशन';

  @override
  String get tabEditable => 'एडिटेबल टेबल';

  @override
  String outputLabel(Object index) {
    return 'आउटपुट f$index';
  }

  @override
  String get expression => 'एक्सप्रेशन';

  @override
  String get removeOutput => 'आउटपुट हटाओ';

  @override
  String get addOutput => 'आउटपुट जोड़ो';

  @override
  String get calculate => 'गणना करो';

  @override
  String outputsEquivalent(Object count) {
    return 'सभी $count आउटपुट इक्विवेलेंट हैं: हर पंक्ति में मेल खाते हैं।';
  }

  @override
  String get outputsDiffer =>
      'आउटपुट इक्विवेलेंट नहीं हैं। हाइलाइट की गई पंक्तियों में वे अलग हैं।';

  @override
  String get minimalForms => 'मिनिमल रूप';

  @override
  String get variables => 'वेरिएबल';

  @override
  String get editableHint =>
      '0, 1 और X (डोंट केयर) के बीच बदलने के लिए f के मान पर टैप करो।';

  @override
  String get allZero => 'सभी 0';

  @override
  String get allOne => 'सभी 1';

  @override
  String get sopMinimal => 'मिनिमल SOP';

  @override
  String get posMinimal => 'मिनिमल POS';

  @override
  String get kmapShort => 'K-मैप';

  @override
  String get circuit => 'सर्किट';

  @override
  String get numberSystems => 'नंबर सिस्टम';

  @override
  String get tabConvert => 'कन्वर्ट';

  @override
  String get tabOperate => 'ऑपरेशन';

  @override
  String get baseBinary => 'बाइनरी';

  @override
  String get baseOctal => 'ऑक्टल';

  @override
  String get baseDecimal => 'डेसिमल';

  @override
  String get baseHex => 'हेक्साडेसिमल';

  @override
  String numberIn(Object base) {
    return '$base में संख्या';
  }

  @override
  String get procedure => 'विधि';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → डेसिमल ($radix की घातें)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'डेसिमल → $base ($radix से भाग)';
  }

  @override
  String get twosComplement => '2\'s कॉम्प्लिमेंट';

  @override
  String bitsCount(Object count) {
    return '$count बिट';
  }

  @override
  String twosNegative(Object value) {
    return '$value के बिट उलटो और 1 जोड़ो।';
  }

  @override
  String get twosPositive => 'धनात्मक: साइन बिट 0 है।';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return '$bits बिट में नहीं आता (रेंज $min से $max)।';
  }

  @override
  String get firstNumber => 'पहली संख्या';

  @override
  String get secondNumber => 'दूसरी संख्या';

  @override
  String get shiftPositions => 'पोज़िशन (डेसिमल)';

  @override
  String remainderLine(Object value) {
    return 'शेषफल: $value';
  }

  @override
  String get bitwise => 'बिट दर बिट';

  @override
  String copyValue(Object base) {
    return '$base कॉपी करो';
  }

  @override
  String valueCopied(Object base) {
    return '$base कॉपी हो गया';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   शेष $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'नीचे से ऊपर शेषफल: $digits';
  }

  @override
  String get opAdd => 'जोड़';

  @override
  String get opSubtract => 'घटाव';

  @override
  String get opMultiply => 'गुणा';

  @override
  String get opDivide => 'पूर्णांक भाग';

  @override
  String opBitwise(Object name) {
    return 'बिटवाइज़ $name';
  }

  @override
  String get opShiftLeft => 'बाएँ शिफ़्ट';

  @override
  String get opShiftRight => 'दाएँ शिफ़्ट';

  @override
  String get historyClearTitle => 'पूरा इतिहास मिटाना है?';

  @override
  String get cannotUndo => 'इसे वापस नहीं किया जा सकता।';

  @override
  String get cancel => 'रद्द करो';

  @override
  String get delete => 'मिटाओ';

  @override
  String get clearAll => 'सब मिटाओ';

  @override
  String get historyEmpty =>
      'जो एक्सप्रेशन तुम हल करोगे, वे यहाँ दिखेंगे। वे तुम्हारे फ़ोन में अपने आप सेव होते हैं।';

  @override
  String get learn => 'सीखो';

  @override
  String get logicGates => 'लॉजिक गेट';

  @override
  String get gatesHint => 'किसी गेट की ट्रुथ टेबल देखने के लिए उस पर टैप करो।';

  @override
  String get booleanLaws => 'बूलियन बीजगणित के नियम';

  @override
  String get lawsHint =>
      'हर नियम का एक उदाहरण है जिसे तुम स्टेप बाय स्टेप हल कर सकते हो।';

  @override
  String get notation => 'मान्य नोटेशन';

  @override
  String get tryIt => 'आज़माओ';

  @override
  String get constants => 'कॉन्स्टेंट';

  @override
  String get gateNotDesc =>
      'इनपुट को उलटता है: 1 बन जाता है 0 और 0 बन जाता है 1।';

  @override
  String get gateAndDesc => 'आउटपुट 1 तभी होता है जब सभी इनपुट 1 हों।';

  @override
  String get gateOrDesc => 'कम से कम एक इनपुट 1 हो तो आउटपुट 1 होता है।';

  @override
  String get gateXorDesc => 'इनपुट अलग-अलग हों तो आउटपुट 1 होता है।';

  @override
  String get gateNandDesc =>
      'नेगेटेड AND। यह यूनिवर्सल है: इससे कोई भी सर्किट बनाया जा सकता है।';

  @override
  String get gateNorDesc => 'नेगेटेड OR। यह भी यूनिवर्सल है।';

  @override
  String get gateXnorDesc =>
      'नेगेटेड XOR: इनपुट बराबर हों तो आउटपुट 1 होता है।';

  @override
  String get simulator => 'सिम्युलेटर';

  @override
  String get replaceBoardTitle => 'बोर्ड बदलना है?';

  @override
  String get replaceBoardBody =>
      'सिम्युलेटर में एक सर्किट सेव है। नया लोड करने पर वह बदल जाएगा।';

  @override
  String get keep => 'रखो';

  @override
  String get replace => 'बदलो';

  @override
  String get removeConnections => 'इसके कनेक्शन हटाओ';

  @override
  String get deletePart => 'पार्ट हटाओ';

  @override
  String get clearBoardTitle => 'बोर्ड खाली करना है?';

  @override
  String get clearBoardBody => 'सभी पार्ट हटा दिए जाएँगे।';

  @override
  String get clear => 'खाली करो';

  @override
  String get partSwitch => 'स्विच';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'कॉन्स्टेंट';

  @override
  String partGate(Object name) {
    return '$name गेट';
  }

  @override
  String get howToUse => 'इस्तेमाल का तरीका';

  @override
  String get howToUseTitle => 'सिम्युलेटर कैसे इस्तेमाल करें';

  @override
  String get howToUseBody =>
      '• नीचे की बार से पार्ट जोड़ो।\n• किसी पार्ट को खिसकाने के लिए उसे ड्रैग करो।\n• जोड़ने के लिए किसी पार्ट के आउटपुट (दाएँ) पर और फिर किसी इनपुट (बाएँ) पर टैप करो।\n• किसी जुड़े इनपुट का तार हटाने के लिए उस पर टैप करो।\n• स्विच का मान बदलने के लिए उस पर टैप करो।\n• किसी पार्ट के इनपुट बदलने या उसे हटाने के लिए उसे देर तक दबाओ।\n• ज़ूम करने के लिए पिंच करो और इधर-उधर जाने के लिए बैकग्राउंड ड्रैग करो।\n\nबोर्ड अपने आप सेव होता है।';

  @override
  String get gotIt => 'समझ गया';

  @override
  String get clearBoard => 'बोर्ड खाली करो';

  @override
  String get wireHint => 'उस इनपुट पर टैप करो जिससे तार जोड़ना है।';

  @override
  String get simulatorEmpty =>
      'शुरू करने के लिए नीचे की बार से स्विच, गेट और एक LED जोड़ो।';

  @override
  String addPart(Object name) {
    return '$name जोड़ो';
  }

  @override
  String get share => 'शेयर करो';

  @override
  String get shareText => 'टेक्स्ट के रूप में शेयर करो';

  @override
  String get shareImage => 'इमेज के रूप में शेयर करो';

  @override
  String get shareFooter => 'BoolLab से हल किया गया';

  @override
  String get shareError => 'शेयर नहीं हो सका।';

  @override
  String get stepsHeading => 'स्टेप';

  @override
  String get moreOptions => 'और विकल्प';

  @override
  String get privacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get linkError => 'लिंक नहीं खुल सका।';
}
