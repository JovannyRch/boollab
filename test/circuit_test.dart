import 'package:algebra_boleana/boolean_solver.dart';
import 'package:algebra_boleana/circuit.dart';
import 'package:algebra_boleana/expr.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  List<bool> outputs(Circuit circuit, List<String> variables) => [
    for (var index = 0; index < 1 << variables.length; index++)
      circuit.simulate({
        for (var i = 0; i < variables.length; i++)
          variables[i]: index & (1 << (variables.length - i - 1)) != 0,
      })[circuit.output.id],
  ];

  const samples = [
    'A·B + ¬C',
    'A ⊕ B ⊕ C',
    "AB + A'C + BC'D",
    '¬(A + B)·C',
    'A',
    '¬A',
    '1',
    'A·¬A',
  ];

  for (final source in samples) {
    test('los tres circuitos reproducen $source', () {
      final expression = parseExpr(source);
      final variables = expression.vars.toList()..sort();
      final expected = truthVector(expression, variables);
      final ones = [
        for (var i = 0; i < expected.length; i++)
          if (expected[i]) i,
      ];
      final zeros = [
        for (var i = 0; i < expected.length; i++)
          if (!expected[i]) i,
      ];
      final sop = parseExpr(
        BooleanSolver.minimalExpression(
          variables: variables,
          terms: ones,
          form: BooleanForm.sop,
        ),
      );
      final pos = parseExpr(
        BooleanSolver.minimalExpression(
          variables: variables,
          terms: zeros,
          form: BooleanForm.pos,
        ),
      );

      final common = Circuit.common(expression, variables);
      final nand = Circuit.nandOnly(sop, variables);
      final nor = Circuit.norOnly(pos, variables);

      expect(outputs(common, variables), expected);
      expect(outputs(nand, variables), expected);
      expect(outputs(nor, variables), expected);
      expect(
        nand.gates
            .where(
              (g) =>
                  g.type.index > GateType.constant.index &&
                  g.type != GateType.output,
            )
            .every((g) => g.type == GateType.nand),
        isTrue,
      );
      expect(
        nor.gates
            .where(
              (g) =>
                  g.type.index > GateType.constant.index &&
                  g.type != GateType.output,
            )
            .every((g) => g.type == GateType.nor),
        isTrue,
      );
    });
  }

  test('NAND–NAND de dos niveles para una suma de productos', () {
    final circuit = Circuit.nandOnly(parseExpr('A·B + C·D'), [
      'A',
      'B',
      'C',
      'D',
    ]);
    // Dos NAND de productos y una NAND final; sin inversores sobrantes.
    expect(circuit.gateCount, 3);
    expect(circuit.gateInputs, 6);
  });

  test('las subexpresiones repetidas comparten compuerta', () {
    final circuit = Circuit.common(parseExpr('¬A·B + ¬A·C'), ['A', 'B', 'C']);
    expect(circuit.gates.where((g) => g.type == GateType.not).length, 1);
  });
}
