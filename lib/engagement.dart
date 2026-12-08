import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pide la calificación en Google Play en buenos momentos y recuerda desde
/// cuándo se usa la app.
///
/// La primera apertura se guarda para que, cuando lleguen los anuncios, los
/// usuarios fundadores reciban la versión Pro sin pagar.
class Engagement {
  Engagement._();

  static final instance = Engagement._();

  static const _firstOpenKey = 'first_open';
  static const _resultsKey = 'results_seen';

  /// Resultados tras los que se pide la calificación. Google limita cuántas
  /// veces aparece la ventana, así que pedirla de más no molesta.
  static const reviewAt = {5, 25, 80};

  /// Se reemplaza en pruebas para no depender de Google Play.
  @visibleForTesting
  static Future<void> Function() requestReview = _platformReview;

  static Future<void> _platformReview() async {
    final review = InAppReview.instance;
    if (await review.isAvailable()) await review.requestReview();
  }

  DateTime? _firstOpen;

  /// Fecha de la primera vez que se abrió la app en este teléfono.
  DateTime? get firstOpen => _firstOpen;

  /// Si la app se instaló antes de [cutoff]. Sirve para regalar la versión
  /// Pro a quienes la usaron cuando no tenía anuncios.
  bool isFounder(DateTime cutoff) {
    final first = _firstOpen;
    return first != null && first.isBefore(cutoff);
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = DateTime.tryParse(prefs.getString(_firstOpenKey) ?? '');
      if (saved != null) {
        _firstOpen = saved;
      } else {
        _firstOpen = DateTime.now().toUtc();
        await prefs.setString(_firstOpenKey, _firstOpen!.toIso8601String());
      }
    } on Object {
      // Sin preferencias no hay fecha; no impide usar la app.
    }
  }

  /// Se llama al volver de un resultado: el usuario acaba de lograr algo.
  Future<void> resultSeen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final count = (prefs.getInt(_resultsKey) ?? 0) + 1;
      await prefs.setInt(_resultsKey, count);
      if (reviewAt.contains(count)) await requestReview();
    } on Object catch (error) {
      debugPrint('Calificación: $error');
    }
  }
}
