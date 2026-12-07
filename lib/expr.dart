import 'app_error.dart';

/// Árbol de expresiones booleanas compartido por el solucionador, el
/// simplificador por leyes y el generador de circuitos.
sealed class Expr {
  Expr();

  bool eval(Map<String, bool> env);
  Set<String> get vars;
  int get literals;
  String _key();

  /// Clave estructural: dos expresiones iguales salvo el orden de los
  /// operandos de AND / OR / XOR comparten clave.
  late final String key = _key();

  @override
  bool operator ==(Object other) => other is Expr && other.key == key;

  @override
  int get hashCode => key.hashCode;

  @override
  String toString() => show(this);
}

final class Var extends Expr {
  Var(this.name);
  final String name;

  @override
  bool eval(Map<String, bool> env) => env[name]!;
  @override
  Set<String> get vars => {name};
  @override
  int get literals => 1;
  @override
  String _key() => name;
}

final class Const extends Expr {
  Const(this.value);
  final bool value;

  @override
  bool eval(Map<String, bool> env) => value;
  @override
  Set<String> get vars => {};
  @override
  int get literals => 0;
  @override
  String _key() => value ? '1' : '0';
}

final class Not extends Expr {
  Not(this.child);
  final Expr child;

  @override
  bool eval(Map<String, bool> env) => !child.eval(env);
  @override
  Set<String> get vars => child.vars;
  @override
  int get literals => child.literals;
  @override
  String _key() => '!(${child.key})';
}

final class And extends Expr {
  And(this.items);
  final List<Expr> items;

  @override
  bool eval(Map<String, bool> env) => items.every((item) => item.eval(env));
  @override
  Set<String> get vars => {for (final item in items) ...item.vars};
  @override
  int get literals => items.fold(0, (sum, item) => sum + item.literals);
  @override
  String _key() =>
      '&(${(items.map((item) => item.key).toList()..sort()).join(',')})';
}

final class Or extends Expr {
  Or(this.items);
  final List<Expr> items;

  @override
  bool eval(Map<String, bool> env) => items.any((item) => item.eval(env));
  @override
  Set<String> get vars => {for (final item in items) ...item.vars};
  @override
  int get literals => items.fold(0, (sum, item) => sum + item.literals);
  @override
  String _key() =>
      '|(${(items.map((item) => item.key).toList()..sort()).join(',')})';
}

final class Xor extends Expr {
  Xor(this.left, this.right);
  final Expr left;
  final Expr right;

  @override
  bool eval(Map<String, bool> env) => left.eval(env) != right.eval(env);
  @override
  Set<String> get vars => {...left.vars, ...right.vars};
  @override
  int get literals => left.literals + right.literals;
  @override
  String _key() => '^(${([left.key, right.key]..sort()).join(',')})';
}

/// AND aplanado: sin AND anidados y sin envolver un único operando.
Expr and(Iterable<Expr> items) {
  final flat = [
    for (final item in items)
      if (item is And) ...item.items else item,
  ];
  if (flat.isEmpty) return Const(true);
  return flat.length == 1 ? flat.single : And(flat);
}

/// OR aplanado: sin OR anidados y sin envolver un único operando.
Expr or(Iterable<Expr> items) {
  final flat = [
    for (final item in items)
      if (item is Or) ...item.items else item,
  ];
  if (flat.isEmpty) return Const(false);
  return flat.length == 1 ? flat.single : Or(flat);
}

String show(Expr expression) => switch (expression) {
  Var(:final name) => name,
  Const(:final value) => value ? '1' : '0',
  Not(:final child) =>
    child is Var || child is Const || child is Not
        ? '¬${show(child)}'
        : '¬(${show(child)})',
  And(:final items) =>
    items
        .map(
          (item) => item is Or || item is Xor ? '(${show(item)})' : show(item),
        )
        .join('·'),
  Xor(:final left, :final right) =>
    '${left is Or ? '(${show(left)})' : show(left)} ⊕ '
        '${right is Or ? '(${show(right)})' : show(right)}',
  Or(:final items) => items.map(show).join(' + '),
};

/// Valores de salida para todas las combinaciones, con la primera variable
/// como bit más significativo.
List<bool> truthVector(Expr expression, List<String> variables) => [
  for (var index = 0; index < 1 << variables.length; index++)
    expression.eval({
      for (var i = 0; i < variables.length; i++)
        variables[i]: index & (1 << (variables.length - i - 1)) != 0,
    }),
];

/// Analiza una expresión. Acepta ¬ ! ~ (prefijo), ' ’ (sufijo), · & * ∧ .
/// o yuxtaposición para AND, + | ∨ para OR y ⊕ ^ para XOR.
Expr parseExpr(String source) {
  final input = source.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  if (input.isEmpty) throw const AppError(AppErrorCode.emptyExpression);
  return _Parser(input).parse();
}

class _Parser {
  _Parser(this.source);

  final String source;
  var position = 0;

  static final _letter = RegExp(r'[A-Z]');
  static final _unaryStart = RegExp(r'[A-Z01(¬!~]');

  Expr parse() {
    final expression = _parseOr();
    if (position != source.length) {
      throw AppError(AppErrorCode.unexpectedSymbol, detail: source[position]);
    }
    return expression;
  }

  Expr _parseOr() {
    final items = [_parseXor()];
    while (_take('+') || _take('|') || _take('∨')) {
      items.add(_parseXor());
    }
    return or(items);
  }

  Expr _parseXor() {
    var left = _parseAnd();
    while (_take('⊕') || _take('^')) {
      left = Xor(left, _parseAnd());
    }
    return left;
  }

  Expr _parseAnd() {
    final items = [_parseUnary()];
    while (true) {
      if (_take('·') || _take('&') || _take('*') || _take('∧') || _take('.')) {
        items.add(_parseUnary());
      } else if (position < source.length &&
          _unaryStart.hasMatch(source[position])) {
        items.add(_parseUnary());
      } else {
        return and(items);
      }
    }
  }

  Expr _parseUnary() {
    if (_take('¬') || _take('!') || _take('~')) return Not(_parseUnary());
    var expression = _parsePrimary();
    while (_take("'") || _take('’')) {
      expression = Not(expression);
    }
    return expression;
  }

  Expr _parsePrimary() {
    if (_take('(')) {
      final expression = _parseOr();
      if (!_take(')')) {
        throw const AppError(AppErrorCode.missingParenthesis);
      }
      return expression;
    }
    if (position >= source.length) {
      throw const AppError(AppErrorCode.incompleteExpression);
    }
    final token = source[position++];
    if (_letter.hasMatch(token)) return Var(token);
    if (token == '0' || token == '1') return Const(token == '1');
    throw AppError(AppErrorCode.invalidSymbol, detail: token);
  }

  bool _take(String token) {
    if (position >= source.length || source[position] != token) return false;
    position++;
    return true;
  }
}
