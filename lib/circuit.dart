import 'expr.dart';

enum GateType { input, constant, not, and, or, xor, nand, nor, xnor, output }

enum CircuitKind { common, nandOnly, norOnly }

class Gate {
  Gate(this.id, this.type, this.inputs, {this.label = '', this.value = false});

  final int id;
  final GateType type;
  final List<int> inputs;

  /// Nombre de la variable para entradas.
  final String label;

  /// Valor fijo para constantes.
  final bool value;
}

/// Circuito combinacional: las compuertas están en orden topológico (cada
/// compuerta aparece después de las que la alimentan) y la última es la
/// salida.
class Circuit {
  Circuit._(this.gates);

  final List<Gate> gates;

  Gate get output => gates.last;
  Iterable<Gate> get inputs => gates.where((g) => g.type == GateType.input);

  /// Compuertas lógicas (sin contar entradas, constantes ni la salida).
  int get gateCount => gates.where(_isLogic).length;

  /// Total de entradas de compuertas: medida clásica del costo de un circuito.
  int get gateInputs =>
      gates.where(_isLogic).fold(0, (sum, gate) => sum + gate.inputs.length);

  static bool _isLogic(Gate gate) =>
      gate.type != GateType.input &&
      gate.type != GateType.constant &&
      gate.type != GateType.output;

  /// Valor de cada compuerta (indexado por id) para las entradas dadas.
  List<bool> simulate(Map<String, bool> values) {
    final result = List<bool>.filled(gates.length, false);
    for (final gate in gates) {
      final ins = [for (final id in gate.inputs) result[id]];
      result[gate.id] = switch (gate.type) {
        GateType.input => values[gate.label] ?? false,
        GateType.constant => gate.value,
        GateType.output => ins.single,
        GateType.not => !ins.single,
        GateType.and => ins.every((v) => v),
        GateType.or => ins.any((v) => v),
        GateType.xor => ins.fold(false, (acc, v) => acc != v),
        GateType.nand => !ins.every((v) => v),
        GateType.nor => !ins.any((v) => v),
        GateType.xnor => !ins.fold(false, (acc, v) => acc != v),
      };
    }
    return result;
  }

  /// Una sola compuerta con sus entradas, para mostrar su símbolo.
  static Circuit single(GateType type) {
    final names = type == GateType.not ? ['A'] : ['A', 'B'];
    final builder = _Builder(names);
    builder.finish(
      builder._add(type, [for (var i = 0; i < names.length; i++) i]),
    );
    return Circuit._(builder.gates);
  }

  /// Circuito con compuertas AND, OR, NOT y XOR que sigue la estructura de
  /// [expression]; las subexpresiones repetidas comparten compuerta.
  static Circuit common(Expr expression, List<String> variables) {
    final builder = _Builder(variables);
    builder.finish(builder.common(expression));
    return Circuit._(builder.gates);
  }

  /// Circuito solo con NAND. Partiendo de una suma de productos mínima se
  /// obtiene la forma clásica NAND–NAND de dos niveles.
  static Circuit nandOnly(Expr expression, List<String> variables) {
    final builder = _Builder(variables);
    builder.finish(builder.universal(expression, GateType.nand));
    return Circuit._(builder.gates);
  }

  /// Circuito solo con NOR. Partiendo de un producto de sumas mínimo se
  /// obtiene la forma clásica NOR–NOR de dos niveles.
  static Circuit norOnly(Expr expression, List<String> variables) {
    final builder = _Builder(variables);
    builder.finish(builder.universal(expression, GateType.nor));
    return Circuit._(builder.gates);
  }
}

class _Builder {
  _Builder(List<String> variables) {
    for (final name in variables) {
      _inputs[name] = _add(GateType.input, const [], label: name);
    }
  }

  final gates = <Gate>[];
  final _inputs = <String, int>{};
  final _memo = <String, int>{};
  final _constants = <bool, int>{};

  int _add(
    GateType type,
    List<int> inputs, {
    String label = '',
    bool value = false,
  }) {
    final gate = Gate(gates.length, type, inputs, label: label, value: value);
    gates.add(gate);
    return gate.id;
  }

  /// Reutiliza una compuerta idéntica si ya existe.
  int _gate(GateType type, List<int> inputs) {
    final sorted = [...inputs]..sort();
    final key = '${type.name}(${sorted.join(',')})';
    return _memo[key] ??= _add(type, inputs);
  }

  int _constant(bool value) =>
      _constants[value] ??= _add(GateType.constant, const [], value: value);

  void finish(int source) => _add(GateType.output, [source]);

  int common(Expr expression) => switch (expression) {
    Var(:final name) => _inputs[name]!,
    Const(:final value) => _constant(value),
    Not(:final child) => _gate(GateType.not, [common(child)]),
    And(:final items) => _gate(GateType.and, items.map(common).toList()),
    Or(:final items) => _gate(GateType.or, items.map(common).toList()),
    Xor(:final left, :final right) => _gate(GateType.xor, [
      common(left),
      common(right),
    ]),
  };

  /// Convierte la señal en una compuerta real. Una señal pendiente de
  /// invertir se resuelve con la compuerta universal y las entradas unidas;
  /// si ya es la salida de un inversor de ese tipo, la doble negación se
  /// cancela sin añadir compuertas.
  int _materialize(({int id, bool inverted}) signal, GateType type) {
    if (!signal.inverted) return signal.id;
    final gate = gates[signal.id];
    if (gate.type == type &&
        gate.inputs.length == 2 &&
        gate.inputs[0] == gate.inputs[1]) {
      return gate.inputs[0];
    }
    return _gate(type, [signal.id, signal.id]);
  }

  int universal(Expr expression, GateType type) {
    ({int id, bool inverted}) plain(int id) => (id: id, inverted: false);
    ({int id, bool inverted}) flip(({int id, bool inverted}) s) =>
        (id: s.id, inverted: !s.inverted);
    int real(({int id, bool inverted}) s) => _materialize(s, type);

    ({int id, bool inverted}) build(Expr node) {
      switch (node) {
        case Var(:final name):
          return plain(_inputs[name]!);
        case Const(:final value):
          return plain(_constant(value));
        case Not(:final child):
          return flip(build(child));
        case Xor(:final left, :final right):
          return build(
            or([
              and([left, Not(right)]),
              and([Not(left), right]),
            ]),
          );
        case And(:final items):
          final ins = items.map(build).toList();
          // NAND: AND = ¬NAND(a, b).   NOR: AND(a, b) = NOR(¬a, ¬b).
          return type == GateType.nand
              ? (id: _gate(type, ins.map(real).toList()), inverted: true)
              : plain(_gate(type, [for (final i in ins) real(flip(i))]));
        case Or(:final items):
          final ins = items.map(build).toList();
          // NAND: OR(a, b) = NAND(¬a, ¬b).   NOR: OR = ¬NOR(a, b).
          return type == GateType.nand
              ? plain(_gate(type, [for (final i in ins) real(flip(i))]))
              : (id: _gate(type, ins.map(real).toList()), inverted: true);
      }
    }

    return real(build(expression));
  }
}
