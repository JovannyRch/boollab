import 'package:algebra_boleana/circuit.dart';
import 'package:algebra_boleana/circuit_view.dart';
import 'package:algebra_boleana/expr.dart';
import 'package:algebra_boleana/simulator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_app.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  final board = find.byWidgetPredicate(
    (w) =>
        w is CustomPaint && w.painter.runtimeType.toString() == '_BoardPainter',
  );
  dynamic painter(WidgetTester tester) =>
      tester.widget<CustomPaint>(board).painter;

  testWidgets('carga un circuito y el interruptor enciende el LED', (
    tester,
  ) async {
    final circuit = Circuit.common(parseExpr('¬A'), ['A']);
    final layout = CircuitLayout(circuit);
    await tester.pumpWidget(
      localizedApp(
        SimulatorScreen(
          circuit: circuit,
          positions: layout.gatePositions,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final parts = painter(tester).board.parts as List;
    expect(parts.length, 3);
    final led = parts.last;
    expect((painter(tester).values as Map)[led.id], isTrue);

    // Centro del interruptor A, en coordenadas de la pantalla.
    final origin = tester.getTopLeft(board);
    final world = layout.gatePositions[0]! + const Offset(20, 17);
    await tester.tapAt(origin + const Offset(24, 24) + world);
    await tester.pumpAndSettle();
    expect((painter(tester).values as Map)[led.id], isFalse);
  });

  testWidgets('la paleta agrega piezas y el tablero se puede vaciar', (
    tester,
  ) async {
    await tester.pumpWidget(localizedApp(const SimulatorScreen()));
    await tester.pumpAndSettle();
    expect(find.textContaining('Agrega interruptores'), findsOneWidget);

    await tester.tap(find.text('Interruptor'));
    await tester.tap(find.text('LED'));
    await tester.pump();
    expect((painter(tester).board.parts as List).length, 2);

    await tester.tap(find.byTooltip('Vaciar tablero'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vaciar'));
    await tester.pumpAndSettle();
    expect((painter(tester).board.parts as List), isEmpty);
  });
}
