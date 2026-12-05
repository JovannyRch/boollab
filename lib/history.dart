import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryEntry {
  const HistoryEntry({
    required this.expression,
    required this.result,
    required this.date,
  });

  final String expression;
  final String result;
  final DateTime date;

  Map<String, Object> toJson() => {
    'e': expression,
    'r': result,
    'd': date.millisecondsSinceEpoch,
  };

  static HistoryEntry? fromJson(Object? json) {
    if (json is! Map) return null;
    final expression = json['e'];
    final result = json['r'];
    final date = json['d'];
    if (expression is! String || result is! String || date is! int) {
      return null;
    }
    return HistoryEntry(
      expression: expression,
      result: result,
      date: DateTime.fromMillisecondsSinceEpoch(date),
    );
  }
}

/// Historial local de expresiones resueltas, guardado automáticamente.
class History extends ChangeNotifier {
  History._();

  static final instance = History._();
  static const _key = 'history.v1';
  static const limit = 100;

  final _entries = <HistoryEntry>[];
  bool _loaded = false;

  List<HistoryEntry> get entries => List.unmodifiable(_entries);

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null) return;
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      _entries
        ..clear()
        ..addAll(decoded.map(HistoryEntry.fromJson).nonNulls);
      notifyListeners();
    } on Object catch (error) {
      // Un historial dañado no debe impedir usar la app.
      debugPrint('No se pudo leer el historial: $error');
    }
  }

  Future<void> add(String expression, String result) async {
    _entries
      ..removeWhere((entry) => entry.expression == expression)
      ..insert(
        0,
        HistoryEntry(
          expression: expression,
          result: result,
          date: DateTime.now(),
        ),
      );
    if (_entries.length > limit) _entries.removeRange(limit, _entries.length);
    notifyListeners();
    await _save();
  }

  Future<void> remove(HistoryEntry entry) async {
    _entries.remove(entry);
    notifyListeners();
    await _save();
  }

  Future<void> clear() async {
    _entries.clear();
    notifyListeners();
    await _save();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _key,
        jsonEncode([for (final entry in _entries) entry.toJson()]),
      );
    } on Object catch (error) {
      debugPrint('No se pudo guardar el historial: $error');
    }
  }
}
