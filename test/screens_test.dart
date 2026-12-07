import 'package:algebra_boleana/base_calculator_screen.dart';
import 'package:algebra_boleana/circuit_screen.dart';
import 'package:algebra_boleana/history.dart';
import 'package:algebra_boleana/learn_screen.dart';
import 'package:algebra_boleana/main.dart';
import 'package:algebra_boleana/truth_table_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_app.dart';

Widget _app(Widget home) => localizedApp(home);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    useSpanish();
  });

  testWidgets('la solución muestra leyes, POS y verificación', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await tester.enterText(find.byType(TextField), '¬(¬A + ¬B)');
    await tester.tap(find.text('Resolver paso a paso'));
    await tester.pumpAndSettle();

    expect(find.text('De Morgan: ¬(X + Y) = ¬X·¬Y'), findsOneWidget);
    expect(find.text('Producto de sumas mínimo (POS)'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Comprobado'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('en las 4 combinaciones'), findsOneWidget);
  });

  testWidgets('resolver guarda la expresión en el historial', (tester) async {
    await History.instance.clear();
    await tester.pumpWidget(const BooleanApp());
    await tester.enterText(find.byType(TextField), 'A + AB');
    await tester.tap(find.text('Resolver paso a paso'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(History.instance.entries.first.expression, 'A + AB');
    expect(History.instance.entries.first.result, 'A');
    expect(find.text('Recientes'), findsOneWidget);
  });

  testWidgets('el circuito cambia de tipo y se simula', (tester) async {
    await tester.pumpWidget(_app(const CircuitScreen(source: 'A·B')));
    expect(find.text('f = A·B'), findsOneWidget);

    await tester.tap(find.text('Solo NOR'));
    await tester.pumpAndSettle();
    // A·B en NOR–NOR: dos inversores NOR y una NOR final.
    expect(find.text('3'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('B = 0'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('A = 0'));
    await tester.pump();
    await tester.tap(find.text('B = 0'));
    await tester.pump();
    expect(find.text('A = 1'), findsOneWidget);
    expect(find.text('B = 1'), findsOneWidget);
    expect(find.text('Salida'), findsOneWidget);
  });

  testWidgets('la tabla compara salidas equivalentes', (tester) async {
    await tester.pumpWidget(_app(const TruthTableScreen(initial: '¬(A·B)')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Agregar salida'));
    await tester.pump();
    await tester.enterText(find.byType(TextField).at(1), '¬A + ¬B');
    await tester.tap(find.text('Calcular'));
    await tester.pump();

    expect(find.textContaining('son equivalentes'), findsOneWidget);
  });

  testWidgets('la tabla editable genera SOP', (tester) async {
    await tester.pumpWidget(_app(const TruthTableScreen()));
    await tester.tap(find.text('Tabla editable'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(SegmentedButton<int>),
        matching: find.text('2'),
      ),
    );
    await tester.pumpAndSettle();
    // Filas 1 y 2 en 1: XOR.
    await tester.tap(find.text('0').at(5));
    await tester.pump();
    expect(find.text('f = Σm(1)'), findsOneWidget);
  });

  testWidgets('la calculadora convierte y opera', (tester) async {
    await tester.pumpWidget(_app(const BaseCalculatorScreen()));
    await tester.enterText(find.byType(TextField), '255');
    await tester.pump();
    expect(find.text('1111 1111'), findsOneWidget);
    expect(find.text('FF'), findsOneWidget);

    await tester.tap(find.text('Operar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('AND'));
    await tester.pump();
    expect(find.text('1000'), findsOneWidget);
  });

  testWidgets('aprender abre el ejemplo de una ley', (tester) async {
    await tester.pumpWidget(_app(const LearnScreen()));
    final probar = find.descendant(
      of: find
          .ancestor(of: find.text('Absorción'), matching: find.byType(Row))
          .first,
      matching: find.text('Probar'),
    );
    await tester.scrollUntilVisible(
      find.text('Absorción'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(probar);
    await tester.pumpAndSettle();
    await tester.tap(probar);
    await tester.pumpAndSettle();
    expect(find.text('Solución'), findsOneWidget);
    expect(find.text('Absorción: X + X·Y = X'), findsOneWidget);
  });
}
