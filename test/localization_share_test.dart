import 'package:algebra_boleana/app_error.dart';
import 'package:algebra_boleana/localization.dart';
import 'package:algebra_boleana/main.dart';
import 'package:algebra_boleana/sharing.dart';
import 'package:algebra_boleana/truth_table_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_app.dart';

const _pngSignature = [0x89, 0x50, 0x4E, 0x47];

void main() {
  final shared = <SharePayload>[];

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    shared.clear();
    Sharing.handler = (payload) async => shared.add(payload);
    useSpanish();
  });

  Future<void> solve(WidgetTester tester, String button) async {
    await tester.enterText(find.byType(TextField), 'A + AB');
    await tester.tap(find.text(button));
    await tester.pumpAndSettle();
  }

  testWidgets('la app se muestra en inglés', (tester) async {
    LocaleController.instance.value = const Locale('en');
    await tester.pumpWidget(const BooleanApp());
    await solve(tester, 'Solve step by step');

    expect(find.text('Absorption: X + X·Y = X'), findsOneWidget);
    expect(find.text('Minimal sum of products (SOP)'), findsOneWidget);
  });

  testWidgets('la app se muestra en portugués', (tester) async {
    LocaleController.instance.value = const Locale('pt');
    await tester.pumpWidget(const BooleanApp());
    await solve(tester, 'Resolver passo a passo');

    expect(find.text('Absorção: X + X·Y = X'), findsOneWidget);
    expect(find.text('Soma de produtos mínima (SOP)'), findsOneWidget);
  });

  testWidgets('el selector cambia y guarda el idioma', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await tester.tap(find.byTooltip('Idioma'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Solve step by step'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('locale'), 'en');

    await tester.tap(find.byTooltip('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('System language'));
    await tester.pumpAndSettle();
    expect(LocaleController.instance.value, isNull);
    expect(prefs.getString('locale'), isNull);
  });

  test('los errores se traducen', () {
    const error = AppError(AppErrorCode.missingParenthesis);
    expect(
      errorText(lookupAppLocalizations(const Locale('en')), error),
      'A parenthesis is not closed.',
    );
    expect(
      errorText(lookupAppLocalizations(const Locale('pt')), error),
      'Falta fechar um parêntese.',
    );
    const symbol = AppError(AppErrorCode.invalidSymbol, detail: '#');
    for (final locale in AppLocalizations.supportedLocales) {
      expect(errorText(lookupAppLocalizations(locale), symbol), contains('#'));
    }
  });

  test('el selector ofrece cada idioma traducido, con su nombre', () {
    expect(
      LocaleController.names.keys.toSet(),
      AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
    );
    expect(LocaleController.names, hasLength(16));
  });

  testWidgets('comparte la solución como texto', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await solve(tester, 'Resolver paso a paso');
    await tester.tap(find.byTooltip('Compartir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Compartir como texto'));
    await tester.pumpAndSettle();

    expect(shared, hasLength(1));
    final text = shared.single.text!;
    expect(text, startsWith('f = A + A·B'));
    expect(text, contains('Absorción: X + X·Y = X'));
    expect(text, endsWith('Resuelto con BoolLab'));
    expect(shared.single.png, isNull);
  });

  testWidgets('comparte la solución como imagen PNG', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await solve(tester, 'Resolver paso a paso');
    await tester.tap(find.byTooltip('Compartir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Compartir como imagen'));
    await tester.pump();
    await tester.runAsync(() async {
      // Hasta 10 s: generar el PNG tarda más con la máquina ocupada.
      for (var i = 0; i < 1000 && shared.isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });

    expect(shared, hasLength(1));
    expect(shared.single.png!.take(4), _pngSignature);
    expect(shared.single.text, isNull);
  });

  testWidgets('la tabla de verdad se comparte alineada', (tester) async {
    await tester.pumpWidget(localizedApp(const TruthTableScreen()));
    await tester.enterText(find.byType(TextField).first, 'A·B');
    await tester.tap(find.text('Calcular'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Compartir'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Compartir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Compartir como texto'));
    await tester.pumpAndSettle();

    expect(shared.single.text, contains('1 │ 1 │ 1'));
  });

  test('truthTableText marca las indiferencias con X', () {
    expect(
      truthTableText(
        ['A'],
        {
          'f': [true, null],
        },
      ),
      'A │ f\n──┼──\n0 │ 1\n1 │ X',
    );
  });
}
