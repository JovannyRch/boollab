import 'package:algebra_boleana/boolean_solver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('solves and minimizes supported boolean expressions', () {
    final solution = BooleanSolver.solve('A·B + A·¬B');

    expect(solution.simplified, 'A');
    expect(solution.rows, hasLength(4));
    expect(solution.rows.where((row) => row.output), hasLength(2));
    expect(solution.groups.single.minterms, [2, 3]);
    expect(
      solution.steps.map((step) => step.detail).join('\n'),
      contains('Distributiva'),
    );
    expect(
      solution.steps.map((step) => step.detail).join('\n'),
      contains('Complemento'),
    );
    expect(BooleanSolver.solve('A + ¬A').simplified, '1');
    expect(BooleanSolver.solve('A + B').simplified, 'B + A');
    expect(
      BooleanSolver.solve('A + B + C + D + E').simplified,
      'E + D + C + B + A',
    );
    expect(BooleanSolver.solve('A⊕B').simplified, '¬A·B + A·¬B');
    expect(() => BooleanSolver.solve('A + )'), throwsFormatException);
  });

  test('uses dont-cares only to improve Karnaugh minimization', () {
    final solution = BooleanSolver.fromMinterms(
      variables: const ['A', 'B'],
      minterms: const [1],
      dontCares: const [3],
    );

    expect(solution.simplified, 'B');
    expect(solution.groups.single.minterms, [1, 3]);
    expect(solution.dontCares, [3]);
    expect(solution.rows[3].output, isFalse);
    expect(
      () => BooleanSolver.fromMinterms(
        variables: const ['A', 'B'],
        minterms: const [1],
        dontCares: const [1],
      ),
      throwsFormatException,
    );
  });

  test('supports POS and five-variable exact maps', () {
    final pos = BooleanSolver.fromTerms(
      variables: const ['A', 'B'],
      terms: const [0],
      form: BooleanForm.pos,
    );
    expect(pos.simplified, '(A + B)');
    expect(pos.rows.map((row) => row.output), [false, true, true, true]);

    final fiveVariables = BooleanSolver.fromMinterms(
      variables: const ['A', 'B', 'C', 'D', 'E'],
      minterms: const [0, 16],
    );
    expect(fiveVariables.rows, hasLength(32));
    expect(fiveVariables.simplified, '¬B·¬C·¬D·¬E');
    expect(fiveVariables.groups.single.minterms, [0, 16]);
  });

  test('matches the validated visual tie-breaker', () {
    final solution = BooleanSolver.fromMinterms(
      variables: const ['A', 'B', 'C', 'D'],
      minterms: const [0, 1, 2, 4, 5, 7, 9, 10, 11, 12, 14, 15],
    );

    expect(solution.groups.map((group) => group.expression), [
      '¬A·¬C',
      '¬B·C·¬D',
      'B·C·D',
      'A·¬B·D',
      'A·B·¬D',
    ]);
  });
}
