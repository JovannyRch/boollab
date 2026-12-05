import 'package:algebra_boleana/circuit.dart';
import 'package:algebra_boleana/expr.dart';
import 'package:algebra_boleana/simulator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('interruptores, compuerta y LED', () {
    final board = SimBoard();
    final a = board.add(GateType.input, Offset.zero);
    final b = board.add(GateType.input, Offset.zero);
    final gate = board.add(GateType.xor, Offset.zero);
    final led = board.add(GateType.output, Offset.zero);
    board
      ..connect(a, gate, 0)
      ..connect(b, gate, 1)
      ..connect(gate, led, 0);

    expect(a.label, 'A');
    expect(b.label, 'B');
    expect(board.simulate()[led.id], isFalse);
    a.on = true;
    expect(board.simulate()[led.id], isTrue);
    b.on = true;
    expect(board.simulate()[led.id], isFalse);
  });

  test('las entradas libres valen 0 y quitar una pieza la desconecta', () {
    final board = SimBoard();
    final a = board.add(GateType.input, Offset.zero)..on = true;
    final not = board.add(GateType.not, Offset.zero);
    final led = board.add(GateType.output, Offset.zero);
    board.connect(not, led, 0);
    expect(board.simulate()[led.id], isTrue);
    board.connect(a, not, 0);
    expect(board.simulate()[led.id], isFalse);
    board.remove(a);
    expect(not.sources.single, isNull);
    expect(board.simulate()[led.id], isTrue);
  });

  test('un LED no puede alimentar otra pieza', () {
    final board = SimBoard();
    final led = board.add(GateType.output, Offset.zero);
    final not = board.add(GateType.not, Offset.zero);
    board.connect(led, not, 0);
    expect(not.sources.single, isNull);
  });

  test('cambiar entradas conserva las conexiones existentes', () {
    final board = SimBoard();
    final a = board.add(GateType.input, Offset.zero);
    final and = board.add(GateType.and, Offset.zero);
    board.connect(a, and, 1);
    board.setInputs(and, 4);
    expect(and.sources, [null, a.id, null, null]);
    board.setInputs(and, 2);
    expect(and.sources, [null, a.id]);
  });

  test('carga un circuito generado y lo reproduce', () {
    final expression = parseExpr("AB + A'C");
    final circuit = Circuit.nandOnly(expression, ['A', 'B', 'C']);
    final board = SimBoard()..load(circuit, const {});
    final switches = board.parts.where((p) => p.type == GateType.input);
    final led = board.parts.singleWhere((p) => p.type == GateType.output);
    for (var index = 0; index < 8; index++) {
      for (final s in switches) {
        final bit = 'ABC'.indexOf(s.label);
        s.on = index & (1 << (2 - bit)) != 0;
      }
      expect(
        board.simulate()[led.id],
        truthVector(expression, ['A', 'B', 'C'])[index],
      );
    }
  });

  test('guarda y restaura el tablero', () {
    final board = SimBoard();
    final a = board.add(GateType.input, const Offset(10, 20))..on = true;
    final led = board.add(GateType.output, const Offset(100, 20));
    board.connect(a, led, 0);

    final restored = SimBoard()..decode(board.encode());
    expect(restored.parts.length, 2);
    expect(restored.parts.first.position, const Offset(10, 20));
    final restoredLed = restored.parts.last;
    expect(restored.simulate()[restoredLed.id], isTrue);
    // Los ids nuevos no chocan con los restaurados.
    expect(restored.add(GateType.and, Offset.zero).id, 2);
  });
}
