// ignore_for_file: invalid_use_of_visible_for_testing_member
// Dibuja las pantallas reales de la app para las capturas de Google Play.
//
//   SHOT_LANGS=es,en flutter test tool/store_screenshots/capture_test.dart
//
// Deja PNG de 1080×2340 en build/store_screenshots/raw/<idioma>/<toma>.png;
// compose.mjs los enmarca después. Vive fuera de test/ para que la suite
// normal no lo ejecute. build.sh lo corre con todo lo necesario.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:algebra_boleana/base_calculator_screen.dart';
import 'package:algebra_boleana/boolean_solver.dart';
import 'package:algebra_boleana/circuit.dart';
import 'package:algebra_boleana/circuit_screen.dart';
import 'package:algebra_boleana/circuit_view.dart';
import 'package:algebra_boleana/expr.dart';
import 'package:algebra_boleana/karnaugh_screen.dart';
import 'package:algebra_boleana/learn_screen.dart';
import 'package:algebra_boleana/localization.dart';
import 'package:algebra_boleana/main.dart';
import 'package:algebra_boleana/result_screen.dart';
import 'package:algebra_boleana/simulator_screen.dart';
import 'package:algebra_boleana/truth_table_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Teléfono de 6.4" a 1080p.
const _physical = Size(1080, 2340);
const _dpr = 2.625;
const _statusBar = 24.0; // dp; la barra la dibuja compose.mjs

final _langs = (Platform.environment['SHOT_LANGS'] ?? 'es')
    .split(',')
    .map((s) => s.trim())
    .where((s) => s.isNotEmpty)
    .toList();

/// flutter_tester no tiene fuentes del sistema: símbolos, CJK, hebreo y
/// devanagari van como familias de respaldo, igual que en un teléfono.
const _fallback = [
  'NotoSans',
  'NotoSansMath',
  'NotoSansSymbols2',
  'NotoSansDevanagari',
  'NotoSansHebrew',
  'NotoSansJP',
  'NotoSansSC',
  'NotoSansKR',
];

Future<void> _loadFonts() async {
  final env = Platform.environment;
  final material = '${env['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
  final cache = '${env['HOME']}/.cache/store_fonts';

  Future<void> load(String family, List<String> paths) async {
    final loader = FontLoader(family);
    for (final p in paths) {
      final file = File(p);
      if (!file.existsSync()) {
        throw StateError('falta la fuente $p (corre fetch_fonts.sh)');
      }
      loader.addFont(
        Future.value(ByteData.sublistView(file.readAsBytesSync())),
      );
    }
    await loader.load();
  }

  final roboto = [
    '$material/Roboto-Regular.ttf',
    '$material/Roboto-Medium.ttf',
    '$material/Roboto-Bold.ttf',
  ];
  await load('Roboto', roboto);
  // Texto sin familia (lienzos del circuito y del mapa) cae en la fuente de
  // prueba, que dibuja cajas; en el teléfono sería Roboto.
  await load('FlutterTest', roboto);
  await load('Ahem', roboto);
  await load('monospace', ['/System/Library/Fonts/Menlo.ttc']);
  await load('MaterialIcons', ['$material/MaterialIcons-Regular.otf']);
  await load('NotoSans', ['$cache/NotoSansVar.ttf']);
  await load('NotoSansMath', ['$cache/NotoSansMath.ttf']);
  await load('NotoSansSymbols2', ['$cache/NotoSansSymbols2.ttf']);
  await load('NotoSansDevanagari', ['$cache/NotoSansDevanagariVar.ttf']);
  await load('NotoSansHebrew', ['$cache/NotoSansHebrewVar.ttf']);
  await load('NotoSansJP', ['$cache/NotoSansJP.ttf']);
  await load('NotoSansSC', ['$cache/NotoSansSC.ttf']);
  await load('NotoSansKR', ['$cache/NotoSansKR.ttf']);
}

ThemeData _theme(String lang) {
  final base = boolLabTheme();
  // Los ideogramas cambian entre japonés y chino: primero el correcto.
  final fallback = [
    for (final f in _fallback)
      if (lang == 'zh' && f == 'NotoSansJP')
        'NotoSansSC'
      else if (lang == 'zh' && f == 'NotoSansSC')
        'NotoSansJP'
      else
        f,
  ];
  return base.copyWith(
    appBarTheme: base.appBarTheme.copyWith(
      titleTextStyle: (base.appBarTheme.titleTextStyle ??
              base.textTheme.titleLarge ??
              const TextStyle())
          .copyWith(fontFamilyFallback: fallback),
    ),
    textTheme: base.textTheme.apply(fontFamilyFallback: fallback),
    primaryTextTheme: base.primaryTextTheme.apply(fontFamilyFallback: fallback),
  );
}

final _boundary = GlobalKey();

Future<void> _pumpApp(WidgetTester tester, String lang, Widget home) async {
  LocaleController.instance.value = Locale(lang);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: _theme(lang),
        home: home,
      ),
    ),
  );
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _unfocus(WidgetTester tester) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await _settle(tester);
}

Future<void> _save(String lang, String name) async {
  final boundary =
      _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: _dpr);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File('build/store_screenshots/raw/$lang/$name.png');
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(data!.buffer.asUint8List());
}

void main() {
  setUpAll(_loadFonts);

  setUp(() => SharedPreferences.setMockInitialValues({}));

  void shot(
    String name,
    Future<void> Function(WidgetTester, String, AppLocalizations) body,
  ) {
    for (final lang in _langs) {
      testWidgets('$name [$lang]', (tester) async {
        tester.view.physicalSize = _physical;
        tester.view.devicePixelRatio = _dpr;
        tester.view.padding = const FakeViewPadding(top: _statusBar * _dpr);
        tester.view.viewPadding = const FakeViewPadding(top: _statusBar * _dpr);
        addTearDown(tester.view.reset);
        await body(tester, lang, lookupAppLocalizations(Locale(lang)));
        await tester.runAsync(() => _save(lang, name));
      });
    }
  }

  // Dos leyes con nombre, SOP y POS, y la comprobación final.
  shot('1_solution', (tester, lang, t) async {
    final solution = BooleanSolver.solve('A·¬B + A·B + ¬A·B·C');
    await _pumpApp(tester, lang, ResultScreen(solution: solution));
  });

  shot('2_karnaugh', (tester, lang, t) async {
    final solution = BooleanSolver.solve('¬B·¬D + A·B + C·D');
    await _pumpApp(tester, lang, KarnaughScreen(solution: solution));
  });

  shot('3_circuit', (tester, lang, t) async {
    await _pumpApp(
      tester,
      lang,
      const CircuitScreen(source: 'A·¬B + A·B + ¬A·B·C'),
    );
    await tester.tap(find.text(t.circuitNandOnly));
    await _settle(tester);
    // B·C = 1 enciende la salida y los cables activos.
    await tester.tap(find.text('B = 0'));
    await tester.tap(find.text('C = 0'));
    await _settle(tester);
  });

  // Suma de un sumador completo, con las tres entradas encendidas.
  shot('4_simulator', (tester, lang, t) async {
    final circuit = Circuit.common(parseExpr('A⊕B⊕C'), ['A', 'B', 'C']);
    await _pumpApp(
      tester,
      lang,
      SimulatorScreen(
        circuit: circuit,
        positions: CircuitLayout(circuit).gatePositions,
      ),
    );
    // Centro de cada interruptor, medido en la captura (lejos del pin).
    for (final y in [141.0, 197.0, 253.0]) {
      await tester.tapAt(Offset(52, y));
      await _settle(tester);
    }
  });

  // Dos expresiones equivalentes por De Morgan.
  shot('5_truth_table', (tester, lang, t) async {
    await _pumpApp(tester, lang, const TruthTableScreen(initial: '¬(A·B)+C'));
    await tester.tap(find.text(t.addOutput));
    await _settle(tester);
    await tester.enterText(find.byType(TextField).last, '¬A+¬B+C');
    await tester.tap(find.text(t.calculate));
    await _unfocus(tester);
  });

  shot('6_numbers', (tester, lang, t) async {
    await _pumpApp(tester, lang, const BaseCalculatorScreen());
    await tester.enterText(find.byType(TextField).first, '2025');
    await _unfocus(tester);
  });

  shot('7_home', (tester, lang, t) async {
    await _pumpApp(tester, lang, const HomeScreen());
    await tester.enterText(find.byType(TextField).first, '(A+B)·¬(A·B)');
    await _unfocus(tester);
  });

  shot('8_learn', (tester, lang, t) async {
    await _pumpApp(tester, lang, const LearnScreen());
  });
}
