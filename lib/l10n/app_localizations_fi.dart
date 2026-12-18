// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'BoolLab';

  @override
  String get homeHeadline => 'Ratkaise logiikkaa\nhyppäämättä vaiheiden yli.';

  @override
  String get homeIntro =>
      'Kirjoita lauseke ja muuta se selitykseksi, jota voit oikeasti opiskella.';

  @override
  String get expressionLabel => 'Boolen lauseke';

  @override
  String get opNegation => 'Negaatio';

  @override
  String get opOpenParen => 'Avaava sulje';

  @override
  String get opCloseParen => 'Sulkeva sulje';

  @override
  String get solveStepByStep => 'Ratkaise vaihe vaiheelta';

  @override
  String get recent => 'Viimeisimmät';

  @override
  String get tools => 'Työkalut';

  @override
  String get toolsIntro =>
      'Kaikki mitä tarvitset harjoitteluun ja tehtäviesi tarkistamiseen.';

  @override
  String get toolSimplify => 'Sievennä lausekkeita';

  @override
  String get toolSimplifyDesc =>
      'Lait vaihe vaiheelta, minimaalinen SOP ja POS';

  @override
  String get toolKarnaugh => 'Karnaugh\'n kartta';

  @override
  String get toolKarnaughDesc => 'Ryhmittele ja minimoi 2–5 muuttujaa';

  @override
  String get toolTruthTable => 'Totuustaulu';

  @override
  String get toolTruthTableDesc =>
      'Useita lähtöjä, ekvivalenssi ja muokattava taulu';

  @override
  String get toolCircuits => 'Logiikkapiirit';

  @override
  String get toolCircuitsDesc =>
      'Tavallinen, vain NAND tai vain NOR, simuloinnilla';

  @override
  String get toolSimulator => 'Piirisimulaattori';

  @override
  String get toolSimulatorDesc =>
      'Rakenna piirisi kytkimillä, porteilla ja LEDeillä';

  @override
  String get toolNumbers => 'Lukujärjestelmät';

  @override
  String get toolNumbersDesc =>
      'Binääri, oktaali, desimaali, heksadesimaali ja laskutoimitukset';

  @override
  String get toolLearn => 'Opi';

  @override
  String get toolLearnDesc => 'Portit, lait ja merkinnät';

  @override
  String get history => 'Historia';

  @override
  String get language => 'Kieli';

  @override
  String get languageSystem => 'Järjestelmän kieli';

  @override
  String get emptyMapTitle => 'Luo tyhjä kartta';

  @override
  String get emptyMapBody => 'Valitse, montako muuttujaa funktiolla on.';

  @override
  String variablesCount(Object count) {
    return '$count muuttujaa';
  }

  @override
  String get errorEmptyExpression => 'Kirjoita lauseke.';

  @override
  String errorTooManyVariables(Object limit) {
    return 'Enintään $limit muuttujaa on tuettu.';
  }

  @override
  String errorUnexpectedSymbol(Object symbol) {
    return 'Odottamaton merkki: $symbol.';
  }

  @override
  String errorInvalidSymbol(Object symbol) {
    return 'Virheellinen merkki: $symbol.';
  }

  @override
  String get errorMissingParenthesis => 'Sulkua ei ole suljettu.';

  @override
  String get errorIncompleteExpression => 'Lauseke on keskeneräinen.';

  @override
  String get errorMapVariables => 'Karnaugh\'n kartta vaatii 2–5 muuttujaa.';

  @override
  String get errorInvalidTerms =>
      'Minimitermien on oltava kelvollisia, eivätkä ne saa toistua.';

  @override
  String get errorEmptyNumber => 'Kirjoita luku.';

  @override
  String errorInvalidDigit(Object digit) {
    return '”$digit” ei ole kelvollinen numero tässä kantaluvussa.';
  }

  @override
  String get errorBitwiseNegative =>
      'Bittioperaatiot käyttävät ei-negatiivisia lukuja.';

  @override
  String get errorDivisionByZero => 'Nollalla ei voi jakaa.';

  @override
  String get errorShiftTooLarge => 'Siirto on liian suuri.';

  @override
  String get errorAtLeastOneExpression => 'Kirjoita vähintään yksi lauseke.';

  @override
  String get solution => 'Ratkaisu';

  @override
  String get copyResult => 'Kopioi tulos';

  @override
  String get resultCopied => 'Tulos kopioitu';

  @override
  String get yourExpression => 'Lausekkeesi';

  @override
  String get minimalSop => 'Minimaalinen tulojen summa (SOP)';

  @override
  String get minimalPos => 'Minimaalinen summien tulo (POS)';

  @override
  String get viewCircuit => 'Näytä logiikkapiiri';

  @override
  String get lawSimplification => 'Sievennys';

  @override
  String get lawsNone =>
      'Lauseketta ei voi enää sieventää Boolen algebran laeilla.';

  @override
  String get lawsIntro =>
      'Jokainen vaihe soveltaa yhtä lakia ja näyttää muuttuvan osan.';

  @override
  String get tabularMethod => 'Taulukkomenetelmä (Quine–McCluskey)';

  @override
  String get tabularIntro =>
      'Tarkistaa tuloksen kanonisen muodon ja ryhmien avulla.';

  @override
  String get truthTable => 'Totuustaulu';

  @override
  String verified(Object result, Object count) {
    return 'Tarkistettu: f = $result vastaa lausekettasi kaikissa $count yhdistelmässä.';
  }

  @override
  String get stepOriginal => 'Alkuperäinen lauseke';

  @override
  String get stepEvaluate => 'Laske yhdistelmät';

  @override
  String stepEvaluateDetail(Object count, Object value) {
    return 'Taulu kokeilee $count yhdistelmää ja säilyttää rivit, joiden lähtö on $value.';
  }

  @override
  String get stepCanonical => 'Muodosta kanoninen muoto';

  @override
  String stepGroup(Object index) {
    return 'Sievennä ryhmä $index';
  }

  @override
  String get stepMinimal => 'Minimaalinen tulos';

  @override
  String get stepNoRedundant => 'Tarpeettomia ryhmiä ei ole jäljellä.';

  @override
  String stepPosGroup(Object term) {
    return 'Ryhmä poistaa muuttuvat muuttujat ja säilyttää termin $term.';
  }

  @override
  String get noteDistributive => 'Osittelulaki';

  @override
  String get noteComplement => 'Komplementti';

  @override
  String get noteIdentity => 'Identiteetti';

  @override
  String noteEliminated(Object variables) {
    return '$variables muuttuvat ja kumoutuvat komplementin perusteella';
  }

  @override
  String get noteUnique => 'Muuta yhdistelmää ei ole.';

  @override
  String get lawConstantNegation => 'Vakion negaatio';

  @override
  String get lawAnnulment => 'Dominanssi';

  @override
  String get lawIdentity => 'Identiteetti';

  @override
  String get lawXorConstant => 'XOR vakion kanssa';

  @override
  String get lawDoubleNegation => 'Kaksoisnegaatio';

  @override
  String get lawIdempotence => 'Idempotenssi';

  @override
  String get lawXorSelf => 'XOR itsensä kanssa';

  @override
  String get lawComplement => 'Komplementti';

  @override
  String get lawAbsorption => 'Absorptio';

  @override
  String get lawAdjacency => 'Osittelulaki ja komplementti';

  @override
  String get lawConsensus => 'Konsensus';

  @override
  String get lawDeMorgan => 'De Morganin laki';

  @override
  String get lawXorNegation => 'XOR:n negaatio';

  @override
  String get lawXorDefinition => 'XOR:n määritelmä';

  @override
  String get lawDistributive => 'Osittelulaki';

  @override
  String get lawMinimalCover =>
      'Minimaalinen peite (konsensus / alkuimplikantit)';

  @override
  String get lawCommutative => 'Vaihdantalaki';

  @override
  String get lawAssociative => 'Liitäntälaki';

  @override
  String get karnaughMap => 'Karnaugh\'n kartta';

  @override
  String get sopOnes => 'SOP · ykköset';

  @override
  String get posZeros => 'POS · nollat';

  @override
  String get grayOrder => 'Gray-järjestys';

  @override
  String get kmapHint =>
      'Napauta solua vaihtaaksesi arvoa 0, 1 ja X (ei väliä). Vastakkaiset reunat ovat myös naapureita.';

  @override
  String kmapAxes(Object rows, Object columns) {
    return 'Rivit $rows · Sarakkeet $columns';
  }

  @override
  String get kmapSwipe => 'Pyyhkäise nähdäksesi kaikki 32 solua';

  @override
  String get kmapWrapHint =>
      'Sama väri vastakkaisilla reunoilla tarkoittaa, että ryhmä jatkuu toiselle puolelle.';

  @override
  String get kmapGroupsOnes => 'Ykkösten minimaaliset ryhmät';

  @override
  String get kmapGroupsZeros => 'Nollien minimaaliset ryhmät';

  @override
  String kmapNoGroups(Object result) {
    return 'Ryhmiä ei tarvita. Sievennetty funktio on $result.';
  }

  @override
  String get result => 'Tulos';

  @override
  String kmapCellHint(Object value) {
    return 'Vaihda arvoon $value';
  }

  @override
  String kmapCellLabel(Object minterm, Object assignment, Object value) {
    return 'Minimitermi $minterm, $assignment, arvo $value';
  }

  @override
  String get kmapDontCare => 'X, ei väliä';

  @override
  String kmapCellGroups(Object groups) {
    return 'ryhmät $groups';
  }

  @override
  String get logicCircuit => 'Logiikkapiiri';

  @override
  String get circuitCommon => 'Tavallinen';

  @override
  String get circuitNandOnly => 'Vain NAND';

  @override
  String get circuitNorOnly => 'Vain NOR';

  @override
  String get circuitSimplified => 'Sievennetty';

  @override
  String get circuitOriginal => 'Alkuperäinen';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimaalinen tulojen summa AND-, OR- ja NOT-porteilla.';

  @override
  String get circuitCommonOriginalDesc =>
      'Noudattaa lausekkeen rakennetta sellaisena kuin kirjoitit sen.';

  @override
  String get circuitNandDesc =>
      'NAND–NAND-muoto: minimaalinen tulojen summa yhdellä porttityypillä.';

  @override
  String get circuitNorDesc =>
      'NOR–NOR-muoto: minimaalinen summien tulo yhdellä porttityypillä.';

  @override
  String get circuitZoomHint =>
      'Zoomaa nipistämällä. Napauta tuloa vaihtaaksesi sen arvon.';

  @override
  String get statGates => 'Portit';

  @override
  String get statInputs => 'Tulot';

  @override
  String get statOutput => 'Lähtö';

  @override
  String get editInSimulator => 'Muokkaa simulaattorissa';

  @override
  String get inputs => 'Tulot';

  @override
  String get tabExpressions => 'Lausekkeet';

  @override
  String get tabEditable => 'Muokattava taulu';

  @override
  String outputLabel(Object index) {
    return 'Lähtö f$index';
  }

  @override
  String get expression => 'Lauseke';

  @override
  String get removeOutput => 'Poista lähtö';

  @override
  String get addOutput => 'Lisää lähtö';

  @override
  String get calculate => 'Laske';

  @override
  String outputsEquivalent(Object count) {
    return 'Kaikki $count lähtöä ovat ekvivalentteja: ne täsmäävät joka rivillä.';
  }

  @override
  String get outputsDiffer =>
      'Lähdöt eivät ole ekvivalentteja. Korostetuilla riveillä ne eroavat.';

  @override
  String get minimalForms => 'Minimaaliset muodot';

  @override
  String get variables => 'Muuttujat';

  @override
  String get editableHint =>
      'Napauta f:n arvoa vaihtaaksesi arvoa 0, 1 ja X (ei väliä).';

  @override
  String get allZero => 'Kaikki 0';

  @override
  String get allOne => 'Kaikki 1';

  @override
  String get sopMinimal => 'Minimaalinen SOP';

  @override
  String get posMinimal => 'Minimaalinen POS';

  @override
  String get kmapShort => 'K-kartta';

  @override
  String get circuit => 'Piiri';

  @override
  String get numberSystems => 'Lukujärjestelmät';

  @override
  String get tabConvert => 'Muunna';

  @override
  String get tabOperate => 'Laske';

  @override
  String get baseBinary => 'Binääri';

  @override
  String get baseOctal => 'Oktaali';

  @override
  String get baseDecimal => 'Desimaali';

  @override
  String get baseHex => 'Heksadesimaali';

  @override
  String numberIn(Object base) {
    return 'Luku ($base)';
  }

  @override
  String get procedure => 'Laskutapa';

  @override
  String toDecimal(Object base, Object radix) {
    return '$base → desimaali ($radix:n potenssit)';
  }

  @override
  String fromDecimal(Object base, Object radix) {
    return 'Desimaali → $base (jako luvulla $radix)';
  }

  @override
  String get twosComplement => 'Kahden komplementti';

  @override
  String bitsCount(Object count) {
    return '$count bittiä';
  }

  @override
  String twosNegative(Object value) {
    return 'Käännä luvun $value bitit ja lisää 1.';
  }

  @override
  String get twosPositive => 'Positiivinen: etumerkkibitti on 0.';

  @override
  String twosOutOfRange(Object bits, Object min, Object max) {
    return 'Ei mahdu $bits bittiin (väli $min…$max).';
  }

  @override
  String get firstNumber => 'Ensimmäinen luku';

  @override
  String get secondNumber => 'Toinen luku';

  @override
  String get shiftPositions => 'Paikat (desimaali)';

  @override
  String remainderLine(Object value) {
    return 'Jakojäännös: $value';
  }

  @override
  String get bitwise => 'Bitti kerrallaan';

  @override
  String copyValue(Object base) {
    return 'Kopioi $base';
  }

  @override
  String valueCopied(Object base) {
    return '$base kopioitu';
  }

  @override
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   jakojäännös $remainder';
  }

  @override
  String remaindersUp(Object digits) {
    return 'Jakojäännökset alhaalta ylös: $digits';
  }

  @override
  String get opAdd => 'Yhteenlasku';

  @override
  String get opSubtract => 'Vähennyslasku';

  @override
  String get opMultiply => 'Kertolasku';

  @override
  String get opDivide => 'Kokonaislukujako';

  @override
  String opBitwise(Object name) {
    return 'Bittikohtainen $name';
  }

  @override
  String get opShiftLeft => 'Siirto vasemmalle';

  @override
  String get opShiftRight => 'Siirto oikealle';

  @override
  String get historyClearTitle => 'Tyhjennetäänkö koko historia?';

  @override
  String get cannotUndo => 'Tätä ei voi kumota.';

  @override
  String get cancel => 'Peruuta';

  @override
  String get delete => 'Poista';

  @override
  String get clearAll => 'Tyhjennä kaikki';

  @override
  String get historyEmpty =>
      'Ratkaisemasi lausekkeet näkyvät tässä. Ne tallentuvat automaattisesti puhelimeesi.';

  @override
  String get learn => 'Opi';

  @override
  String get logicGates => 'Logiikkaportit';

  @override
  String get gatesHint => 'Napauta porttia nähdäksesi sen totuustaulun.';

  @override
  String get booleanLaws => 'Boolen algebran lait';

  @override
  String get lawsHint =>
      'Jokaisella lailla on esimerkki, jonka voit ratkaista vaihe vaiheelta.';

  @override
  String get notation => 'Hyväksytyt merkinnät';

  @override
  String get tryIt => 'Kokeile';

  @override
  String get constants => 'Vakiot';

  @override
  String get gateNotDesc =>
      'Kääntää tulon: 1 muuttuu 0:ksi ja 0 muuttuu 1:ksi.';

  @override
  String get gateAndDesc => 'Antaa 1 vain, jos kaikki tulot ovat 1.';

  @override
  String get gateOrDesc => 'Antaa 1, jos vähintään yksi tulo on 1.';

  @override
  String get gateXorDesc => 'Antaa 1, kun tulot ovat erisuuret.';

  @override
  String get gateNandDesc =>
      'Negatoitu AND. Se on universaali: sillä voi rakentaa minkä tahansa piirin.';

  @override
  String get gateNorDesc => 'Negatoitu OR. Sekin on universaali.';

  @override
  String get gateXnorDesc => 'Negatoitu XOR: antaa 1, kun tulot ovat samat.';

  @override
  String get simulator => 'Simulaattori';

  @override
  String get replaceBoardTitle => 'Korvataanko alusta?';

  @override
  String get replaceBoardBody =>
      'Simulaattorissa on tallennettu piiri. Uuden lataaminen korvaa sen.';

  @override
  String get keep => 'Säilytä';

  @override
  String get replace => 'Korvaa';

  @override
  String get removeConnections => 'Poista sen kytkennät';

  @override
  String get deletePart => 'Poista osa';

  @override
  String get clearBoardTitle => 'Tyhjennetäänkö alusta?';

  @override
  String get clearBoardBody => 'Kaikki osat poistetaan.';

  @override
  String get clear => 'Tyhjennä';

  @override
  String get partSwitch => 'Kytkin';

  @override
  String get partLed => 'LED';

  @override
  String get partConstant => 'Vakio';

  @override
  String partGate(Object name) {
    return '$name-portti';
  }

  @override
  String get howToUse => 'Käyttöohje';

  @override
  String get howToUseTitle => 'Simulaattorin käyttö';

  @override
  String get howToUseBody =>
      '• Lisää osia alapalkista.\n• Siirrä osaa vetämällä.\n• Yhdistä osat napauttamalla ensin osan lähtöä (oikealla) ja sitten tuloa (vasemmalla).\n• Napauta kytkettyä tuloa irrottaaksesi sen johdon.\n• Napauta kytkintä vaihtaaksesi sen arvon.\n• Paina osaa pitkään muuttaaksesi sen tuloja tai poistaaksesi sen.\n• Zoomaa nipistämällä ja liiku vetämällä taustaa.\n\nAlusta tallentuu automaattisesti.';

  @override
  String get gotIt => 'Selvä';

  @override
  String get clearBoard => 'Tyhjennä alusta';

  @override
  String get wireHint => 'Napauta tuloa, johon haluat kytkeä johdon.';

  @override
  String get simulatorEmpty =>
      'Aloita lisäämällä kytkimiä, portteja ja LED alapalkista.';

  @override
  String addPart(Object name) {
    return 'Lisää $name';
  }

  @override
  String get share => 'Jaa';

  @override
  String get shareText => 'Jaa tekstinä';

  @override
  String get shareImage => 'Jaa kuvana';

  @override
  String get shareFooter => 'Ratkaistu BoolLab-sovelluksella';

  @override
  String get shareError => 'Jakaminen epäonnistui.';

  @override
  String get stepsHeading => 'Vaiheet';

  @override
  String get moreOptions => 'Lisää vaihtoehtoja';

  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get linkError => 'Linkkiä ei voitu avata.';
}
