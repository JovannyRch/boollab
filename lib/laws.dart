import 'boolean_solver.dart';
import 'expr.dart';

/// Un paso de simplificación algebraica: la ley aplicada, el fragmento que
/// cambió y la expresión completa resultante.
class LawStep {
  const LawStep({
    required this.law,
    required this.before,
    required this.after,
    required this.result,
  });

  final String law;
  final String before;
  final String after;
  final String result;
}

class LawSimplification {
  const LawSimplification({
    required this.original,
    required this.steps,
    required this.result,
    required this.verified,
    required this.combinations,
  });

  final String original;
  final List<LawStep> steps;
  final String result;

  /// La tabla de verdad del resultado coincide con la de la expresión
  /// original en todas las combinaciones.
  final bool verified;
  final int combinations;
}

typedef _Rewrite = ({Expr before, Expr after, String law, Expr replacement});
typedef _Rule = _Rewrite? Function(Expr node);

/// Simplifica aplicando leyes del álgebra de Boole una por una, como se haría
/// en papel. Si las leyes locales no alcanzan la forma mínima, el último paso
/// usa los implicantes primos (Quine–McCluskey) y lo dice explícitamente.
class LawSimplifier {
  static const maxSteps = 80;
  static const _maxTerms = 64;

  static LawSimplification simplify(String source) {
    final original = parseExpr(source);
    final variables = original.vars.toList()..sort();
    var current = original;
    final steps = <LawStep>[];

    for (var i = 0; i < maxSteps; i++) {
      final rewrite = _step(current);
      if (rewrite == null) break;
      current = rewrite.$1;
      steps.add(
        LawStep(
          law: rewrite.$2.law,
          before: show(rewrite.$2.before),
          after: show(rewrite.$2.after),
          result: show(current),
        ),
      );
    }

    final expected = truthVector(original, variables);
    if (variables.length <= 8) {
      final minimal = parseExpr(
        BooleanSolver.minimalExpression(
          variables: variables,
          terms: [
            for (var i = 0; i < expected.length; i++)
              if (expected[i]) i,
          ],
          form: BooleanForm.sop,
        ),
      );
      if (minimal.literals < current.literals ||
          !_sameFunction(current, original, variables)) {
        steps.add(
          LawStep(
            law: 'Cobertura mínima (consenso / implicantes primos)',
            before: show(current),
            after: show(minimal),
            result: show(minimal),
          ),
        );
        current = minimal;
      }
    }

    return LawSimplification(
      original: show(original),
      steps: steps,
      result: show(current),
      verified: _sameFunction(current, original, variables),
      combinations: 1 << variables.length,
    );
  }

  static bool _sameFunction(Expr a, Expr b, List<String> variables) {
    final left = truthVector(a, variables);
    final right = truthVector(b, variables);
    for (var i = 0; i < left.length; i++) {
      if (left[i] != right[i]) return false;
    }
    return true;
  }

  /// Reglas que reducen; se prueban en todo el árbol antes de las que
  /// reestructuran (De Morgan, XOR) y, al final, la distributiva.
  static final List<List<_Rule>> _tiers = [
    [
      _constants,
      _doubleNegation,
      _idempotent,
      _complement,
      _absorption,
      _complementAbsorption,
      _adjacency,
      _consensus,
    ],
    [_deMorgan, _xorExpansion],
    [_distribute],
  ];

  static (Expr, _Rewrite)? _step(Expr root) {
    for (final tier in _tiers) {
      final found = _applyAnywhere(root, tier);
      if (found != null) return found;
    }
    return null;
  }

  static (Expr, _Rewrite)? _applyAnywhere(Expr node, List<_Rule> rules) {
    for (final rule in rules) {
      final rewrite = rule(node);
      if (rewrite != null) return (rewrite.replacement, rewrite);
    }
    switch (node) {
      case Not(:final child):
        final found = _applyAnywhere(child, rules);
        if (found != null) return (Not(found.$1), found.$2);
      case Xor(:final left, :final right):
        final inLeft = _applyAnywhere(left, rules);
        if (inLeft != null) return (Xor(inLeft.$1, right), inLeft.$2);
        final inRight = _applyAnywhere(right, rules);
        if (inRight != null) return (Xor(left, inRight.$1), inRight.$2);
      case And(:final items) || Or(:final items):
        for (var i = 0; i < items.length; i++) {
          final found = _applyAnywhere(items[i], rules);
          if (found == null) continue;
          final next = [...items]..[i] = found.$1;
          return (node is And ? and(next) : or(next), found.$2);
        }
      case Var() || Const():
        break;
    }
    return null;
  }

  static Expr _negate(Expr expression) =>
      expression is Not ? expression.child : Not(expression);

  static List<Expr> _factors(Expr term) => term is And ? term.items : [term];

  /// [before] y [after] son el fragmento que se muestra; [replacement] es el
  /// nodo completo que sustituye al actual (por omisión, [after]).
  static _Rewrite _rewrite(
    Expr before,
    Expr after,
    String law, {
    Expr? replacement,
  }) => (
    before: before,
    after: after,
    law: law,
    replacement: replacement ?? after,
  );

  static Expr _without(List<Expr> terms, int index, [Expr? insteadAt]) => or([
    for (var k = 0; k < terms.length; k++)
      if (k != index) terms[k] else ?insteadAt,
  ]);

  // ---- Reglas -----------------------------------------------------------

  static _Rewrite? _constants(Expr node) {
    switch (node) {
      case Not(child: Const(:final value)):
        return _rewrite(node, Const(!value), 'Negación de constante');
      case And(:final items):
        if (items.any((item) => item == Const(false))) {
          return _rewrite(node, Const(false), 'Anulación: X·0 = 0');
        }
        if (items.any((item) => item == Const(true))) {
          return _rewrite(
            node,
            and(items.where((item) => item != Const(true))),
            'Identidad: X·1 = X',
          );
        }
      case Or(:final items):
        if (items.any((item) => item == Const(true))) {
          return _rewrite(node, Const(true), 'Anulación: X + 1 = 1');
        }
        if (items.any((item) => item == Const(false))) {
          return _rewrite(
            node,
            or(items.where((item) => item != Const(false))),
            'Identidad: X + 0 = X',
          );
        }
      case Xor(:final left, :final right):
        for (final (constant, other) in [(left, right), (right, left)]) {
          if (constant is Const) {
            return _rewrite(
              node,
              constant.value ? Not(other) : other,
              constant.value ? 'XOR con 1: X ⊕ 1 = ¬X' : 'XOR con 0: X ⊕ 0 = X',
            );
          }
        }
      default:
        break;
    }
    return null;
  }

  static _Rewrite? _doubleNegation(Expr node) =>
      node is Not && node.child is Not
      ? _rewrite(node, (node.child as Not).child, 'Doble negación: ¬¬X = X')
      : null;

  static _Rewrite? _idempotent(Expr node) {
    if (node is! And && node is! Or) return null;
    final items = node is And ? node.items : (node as Or).items;
    final unique = items.toSet();
    if (unique.length == items.length) return null;
    return _rewrite(
      node,
      node is And ? and(unique) : or(unique),
      node is And ? 'Idempotencia: X·X = X' : 'Idempotencia: X + X = X',
    );
  }

  static _Rewrite? _complement(Expr node) {
    if (node is Xor && node.left == node.right) {
      return _rewrite(node, Const(false), 'XOR consigo mismo: X ⊕ X = 0');
    }
    if (node is! And && node is! Or) return null;
    final items = node is And ? node.items : (node as Or).items;
    final keys = items.toSet();
    if (!items.any((item) => keys.contains(_negate(item)))) return null;
    return node is And
        ? _rewrite(node, Const(false), 'Complemento: X·¬X = 0')
        : _rewrite(node, Const(true), 'Complemento: X + ¬X = 1');
  }

  /// X + X·Y = X   y su dual   X·(X + Y) = X
  static _Rewrite? _absorption(Expr node) {
    if (node is Or) {
      final terms = node.items;
      for (var i = 0; i < terms.length; i++) {
        final small = _factors(terms[i]).toSet();
        for (var j = 0; j < terms.length; j++) {
          if (i == j) continue;
          final big = _factors(terms[j]).toSet();
          if (big.length > small.length && big.containsAll(small)) {
            return _rewrite(
              or([terms[i], terms[j]]),
              terms[i],
              'Absorción: X + X·Y = X',
              replacement: _without(terms, j),
            );
          }
        }
      }
    }
    if (node is And) {
      final items = node.items;
      for (var i = 0; i < items.length; i++) {
        for (var j = 0; j < items.length; j++) {
          final sum = items[j];
          if (i != j && sum is Or && sum.items.contains(items[i])) {
            return _rewrite(
              and([items[i], sum]),
              items[i],
              'Absorción: X·(X + Y) = X',
              replacement: and([
                for (var k = 0; k < items.length; k++)
                  if (k != j) items[k],
              ]),
            );
          }
        }
      }
    }
    return null;
  }

  /// X·P + ¬X·P·Q = X·P + P·Q   y su dual   X·(¬X + Y) = X·Y
  static _Rewrite? _complementAbsorption(Expr node) {
    if (node is Or) {
      final terms = node.items;
      for (var i = 0; i < terms.length; i++) {
        final small = _factors(terms[i]);
        for (final literal in small) {
          final rest = small.where((item) => item != literal).toSet();
          for (var j = 0; j < terms.length; j++) {
            if (i == j) continue;
            final big = _factors(terms[j]);
            final opposite = _negate(literal);
            if (!big.contains(opposite)) continue;
            final reduced = big.where((item) => item != opposite).toList();
            if (reduced.isEmpty || !reduced.toSet().containsAll(rest)) continue;
            if (reduced.length == rest.length) continue; // es adyacencia
            return _rewrite(
              or([terms[i], terms[j]]),
              or([terms[i], and(reduced)]),
              'Simplificación: X + ¬X·Y = X + Y',
              replacement: _without(terms, j, and(reduced)),
            );
          }
        }
      }
    }
    if (node is And) {
      final items = node.items;
      for (var i = 0; i < items.length; i++) {
        final opposite = _negate(items[i]);
        for (var j = 0; j < items.length; j++) {
          final sum = items[j];
          if (i == j || sum is! Or || !sum.items.contains(opposite)) continue;
          final reduced = or(sum.items.where((item) => item != opposite));
          return _rewrite(
            and([items[i], sum]),
            and([items[i], reduced]),
            'Simplificación: X·(¬X + Y) = X·Y',
            replacement: and([...items]..[j] = reduced),
          );
        }
      }
    }
    return null;
  }

  /// X·P + ¬X·P = P   (distributiva + complemento + identidad)
  static _Rewrite? _adjacency(Expr node) {
    if (node is! Or) return null;
    final terms = node.items;
    for (var i = 0; i < terms.length; i++) {
      final first = _factors(terms[i]);
      for (var j = i + 1; j < terms.length; j++) {
        final second = _factors(terms[j]).toSet();
        if (first.length != second.length) continue;
        final differing = first
            .where((item) => !second.contains(item))
            .toList();
        if (differing.length != 1 ||
            !second.contains(_negate(differing.single))) {
          continue;
        }
        final common = first.where((item) => item != differing.single);
        final merged = and(common);
        final next = [
          for (var k = 0; k < terms.length; k++)
            if (k == i) merged else if (k != j) terms[k],
        ];
        return _rewrite(
          or([terms[i], terms[j]]),
          merged,
          'Distributiva y complemento: X·P + ¬X·P = P·(X + ¬X) = P',
          replacement: or(next),
        );
      }
    }
    return null;
  }

  /// X·P + ¬X·Q + P·Q = X·P + ¬X·Q
  static _Rewrite? _consensus(Expr node) {
    if (node is! Or) return null;
    final terms = node.items;
    for (var i = 0; i < terms.length; i++) {
      final first = _factors(terms[i]);
      for (var j = 0; j < terms.length; j++) {
        if (i == j) continue;
        final second = _factors(terms[j]);
        for (final literal in first) {
          if (!second.contains(_negate(literal))) continue;
          final needed = {
            ...first.where((item) => item != literal),
            ...second.where((item) => item != _negate(literal)),
          };
          if (needed.any((item) => needed.contains(_negate(item)))) continue;
          for (var k = 0; k < terms.length; k++) {
            if (k == i || k == j) continue;
            if (_factors(terms[k]).toSet().containsAll(needed)) {
              return _rewrite(
                or([terms[i], terms[j], terms[k]]),
                or([terms[i], terms[j]]),
                'Consenso: X·Y + ¬X·Z + Y·Z = X·Y + ¬X·Z',
                replacement: _without(terms, k),
              );
            }
          }
        }
      }
    }
    return null;
  }

  static _Rewrite? _deMorgan(Expr node) {
    if (node is! Not) return null;
    return switch (node.child) {
      And(:final items) => _rewrite(
        node,
        or(items.map(Not.new)),
        'De Morgan: ¬(X·Y) = ¬X + ¬Y',
      ),
      Or(:final items) => _rewrite(
        node,
        and(items.map(Not.new)),
        'De Morgan: ¬(X + Y) = ¬X·¬Y',
      ),
      Xor(:final left, :final right) => _rewrite(
        node,
        or([
          and([left, right]),
          and([_negate(left), _negate(right)]),
        ]),
        'Negación de XOR: ¬(X ⊕ Y) = X·Y + ¬X·¬Y',
      ),
      _ => null,
    };
  }

  static _Rewrite? _xorExpansion(Expr node) {
    if (node is! Xor) return null;
    return _rewrite(
      node,
      or([
        and([node.left, _negate(node.right)]),
        and([_negate(node.left), node.right]),
      ]),
      'Definición de XOR: X ⊕ Y = X·¬Y + ¬X·Y',
    );
  }

  /// (X + Y)·Z = X·Z + Y·Z
  static _Rewrite? _distribute(Expr node) {
    if (node is! And) return null;
    final index = node.items.indexWhere((item) => item is Or);
    if (index < 0) return null;
    final sum = node.items[index] as Or;
    final rest = [
      for (var i = 0; i < node.items.length; i++)
        if (i != index) node.items[i],
    ];
    final restSize = rest.whereType<Or>().fold<int>(
      1,
      (size, item) => size * item.items.length,
    );
    if (sum.items.length * restSize > _maxTerms) return null;
    return _rewrite(
      node,
      or([
        for (final term in sum.items) and([term, ...rest]),
      ]),
      'Distributiva: (X + Y)·Z = X·Z + Y·Z',
    );
  }
}
