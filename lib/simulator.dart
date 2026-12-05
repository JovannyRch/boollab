import 'dart:convert';
import 'dart:ui';

import 'circuit.dart';

/// Pieza colocada en el simulador libre.
class SimPart {
  SimPart({
    required this.id,
    required this.type,
    required this.position,
    required int inputs,
    this.label = '',
    this.on = false,
  }) : sources = List<int?>.filled(inputs, null);

  final int id;

  /// [GateType.input] es un interruptor y [GateType.output] un LED.
  final GateType type;
  Offset position;
  String label;

  /// Estado del interruptor.
  bool on;

  /// Pieza conectada a cada entrada, o null si está libre.
  List<int?> sources;

  static int defaultInputs(GateType type) => switch (type) {
    GateType.input || GateType.constant => 0,
    GateType.not || GateType.output => 1,
    _ => 2,
  };

  static bool canResize(GateType type) => switch (type) {
    GateType.and ||
    GateType.or ||
    GateType.xor ||
    GateType.nand ||
    GateType.nor ||
    GateType.xnor => true,
    _ => false,
  };

  /// Vista como [Gate] para reutilizar el dibujo de los circuitos.
  Gate asGate() =>
      Gate(id, type, [for (final _ in sources) 0], label: label, value: on);

  Map<String, Object?> toJson() => {
    'id': id,
    't': type.name,
    'x': position.dx,
    'y': position.dy,
    'l': label,
    'on': on,
    's': sources,
  };

  static SimPart? fromJson(Object? json) {
    if (json is! Map) return null;
    final type = GateType.values.where((t) => t.name == json['t']).firstOrNull;
    final id = json['id'];
    final x = json['x'];
    final y = json['y'];
    final sources = json['s'];
    if (type == null || id is! int || x is! num || y is! num) return null;
    if (sources is! List) return null;
    return SimPart(
      id: id,
      type: type,
      position: Offset(x.toDouble(), y.toDouble()),
      inputs: sources.length,
      label: json['l'] is String ? json['l'] as String : '',
      on: json['on'] == true,
    )..sources = [for (final s in sources) s is int ? s : null];
  }
}

/// Circuito editable: piezas libres conectadas a mano.
class SimBoard {
  final parts = <SimPart>[];
  int _nextId = 0;

  SimPart? byId(int id) => parts.where((p) => p.id == id).firstOrNull;

  SimPart add(GateType type, Offset position) {
    final part = SimPart(
      id: _nextId++,
      type: type,
      position: position,
      inputs: SimPart.defaultInputs(type),
      label: switch (type) {
        GateType.input => _nextLabel('ABCDEFGHIJKLMNOPQRSTUVWXYZ', type),
        GateType.output => _nextLabel('FGHPQRSTUVWXYZ', type),
        _ => '',
      },
    );
    parts.add(part);
    return part;
  }

  String _nextLabel(String letters, GateType type) {
    final used = {
      for (final p in parts)
        if (p.type == type) p.label,
    };
    for (final letter in letters.split('')) {
      if (!used.contains(letter)) return letter;
    }
    return '?';
  }

  void remove(SimPart part) {
    parts.remove(part);
    for (final other in parts) {
      for (var i = 0; i < other.sources.length; i++) {
        if (other.sources[i] == part.id) other.sources[i] = null;
      }
    }
  }

  /// Conecta la salida de [from] a la entrada [pin] de [to].
  void connect(SimPart from, SimPart to, int pin) {
    if (from.type == GateType.output) return;
    to.sources[pin] = from.id;
  }

  void setInputs(SimPart part, int count) {
    part.sources = [
      for (var i = 0; i < count; i++)
        i < part.sources.length ? part.sources[i] : null,
    ];
  }

  void clear() {
    parts.clear();
    _nextId = 0;
  }

  /// Valor de salida de cada pieza. Las entradas libres valen 0. Si hay
  /// realimentación, se itera hasta estabilizar (o un máximo de pasadas).
  Map<int, bool> simulate() {
    final values = {for (final p in parts) p.id: false};
    for (var pass = 0; pass < parts.length + 2; pass++) {
      var changed = false;
      for (final part in parts) {
        final ins = [
          for (final s in part.sources) s == null ? false : values[s] ?? false,
        ];
        final next = switch (part.type) {
          GateType.input => part.on,
          GateType.constant => part.on,
          GateType.output => ins.single,
          GateType.not => !ins.single,
          GateType.and => ins.every((v) => v),
          GateType.or => ins.any((v) => v),
          GateType.xor => ins.fold(false, (a, v) => a != v),
          GateType.nand => !ins.every((v) => v),
          GateType.nor => !ins.any((v) => v),
          GateType.xnor => !ins.fold(false, (a, v) => a != v),
        };
        if (values[part.id] != next) {
          values[part.id] = next;
          changed = true;
        }
      }
      if (!changed) break;
    }
    return values;
  }

  /// Copia un circuito generado, con las posiciones de su dibujo.
  void load(Circuit circuit, Map<int, Offset> positions) {
    clear();
    final ids = <int, int>{};
    for (final gate in circuit.gates) {
      final part = SimPart(
        id: _nextId++,
        type: gate.type,
        position: positions[gate.id] ?? Offset.zero,
        inputs: gate.inputs.length,
        label: gate.type == GateType.output ? 'F' : gate.label,
        on: gate.value,
      );
      ids[gate.id] = part.id;
      parts.add(part);
    }
    for (final gate in circuit.gates) {
      final part = byId(ids[gate.id]!)!;
      for (var i = 0; i < gate.inputs.length; i++) {
        part.sources[i] = ids[gate.inputs[i]];
      }
    }
  }

  String encode() => jsonEncode([for (final p in parts) p.toJson()]);

  void decode(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! List) return;
    clear();
    parts.addAll(decoded.map(SimPart.fromJson).nonNulls);
    _nextId = parts.fold(0, (m, p) => p.id >= m ? p.id + 1 : m);
    final ids = {for (final p in parts) p.id};
    for (final part in parts) {
      for (var i = 0; i < part.sources.length; i++) {
        if (!ids.contains(part.sources[i])) part.sources[i] = null;
      }
    }
  }
}
