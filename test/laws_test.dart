import 'dart:math';

import 'package:algebra_boleana/expr.dart';
import 'package:algebra_boleana/laws.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  LawSimplification run(String source) => LawSimplifier.simplify(source);

  test('absorción', () {
    final result = run('A + A·B');
    expect(result.result, 'A');
    expect(result.steps.single.law, startsWith('Absorción'));
    expect(result.verified, isTrue);
  });

  test('De Morgan y doble negación', () {
    final result = run('¬(¬A + ¬B)');
    expect(result.result, 'A·B');
    expect(result.steps.first.law, startsWith('De Morgan'));
    expect(result.steps.map((step) => step.law), contains(startsWith('Doble')));
  });

  test('adyacencia', () {
    final result = run("AB + AB'");
    expect(result.result, 'A');
    expect(result.steps.single.law, startsWith('Distributiva y complemento'));
  });

  test('simplificación X + ¬X·Y', () {
    expect(run('A + ¬A·B').result, 'A + B');
  });

  test('consenso conserva los demás términos', () {
    final result = run('AB + ¬AC + BC + D');
    expect(result.steps.single.law, startsWith('Consenso'));
    expect(parseExpr(result.result), parseExpr('AB + ¬AC + D'));
  });

  test('absorción conserva los demás términos', () {
    expect(parseExpr(run('A + AB + C').result), parseExpr('A + C'));
  });

  test('distributiva y complemento', () {
    expect(run('(A + B)(A + ¬B)').result, 'A');
  });

  test('XOR se expande y se reduce', () {
    expect(run('A ⊕ A').result, '0');
    expect(parseExpr(run('A ⊕ B').result), parseExpr("AB' + A'B"));
  });

  test('constantes', () {
    expect(run('A·1 + 0').result, 'A');
    expect(run('A + ¬A').result, '1');
    expect(run('A·¬A').result, '0');
  });

  test(
    'cuando las leyes locales no alcanzan, recurre a la cobertura mínima',
    () {
      // Función cíclica: ningún término desaparece por absorción ni consenso
      // directos, pero existe una cobertura con menos literales.
      final result = run("A'B + B'C + AC' + A'C + BC' + AB'");
      expect(result.verified, isTrue);
      expect(parseExpr(result.result).literals, lessThanOrEqualTo(6));
    },
  );

  test('la salida es equivalente a la entrada en expresiones aleatorias', () {
    final random = Random(7);
    const variables = ['A', 'B', 'C', 'D'];

    Expr build(int depth) {
      if (depth == 0 || random.nextInt(4) == 0) {
        final leaf = random.nextInt(12) == 0
            ? Const(random.nextBool())
            : Var(variables[random.nextInt(variables.length)]);
        return random.nextBool() ? Not(leaf) : leaf;
      }
      final next = switch (random.nextInt(5)) {
        0 => Not(build(depth - 1)),
        1 => Xor(build(depth - 1), build(depth - 1)),
        2 || 3 => and([build(depth - 1), build(depth - 1)]),
        _ => or([build(depth - 1), build(depth - 1), build(depth - 1)]),
      };
      return next;
    }

    for (var i = 0; i < 400; i++) {
      final source = show(build(4));
      final result = run(source);
      final original = parseExpr(source);
      final names = original.vars.toList()..sort();
      final simplified = parseExpr(result.result);
      expect(
        simplified.vars.every(names.contains),
        isTrue,
        reason: '$source → ${result.result}',
      );
      expect(
        truthVector(simplified, names),
        truthVector(original, names),
        reason: '$source → ${result.result}',
      );
      expect(result.verified, isTrue, reason: source);
      for (final step in result.steps) {
        // Cada resultado intermedio debe poder volver a leerse.
        expect(
          () => parseExpr(step.result),
          returnsNormally,
          reason: step.result,
        );
      }
    }
  });
}
