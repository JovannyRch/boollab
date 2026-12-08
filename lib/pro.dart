import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pago único de por vida (producto no consumible). Debe coincidir con el
/// ID en Google Play Console.
const kProLifetimeId = 'pro_lifetime';

/// Avisos de la tienda; la interfaz los muestra en el idioma elegido.
enum ProMessage { pending, purchased, restored, error, unavailable, notFound }

/// Versión Pro: quita los anuncios con un pago único.
///
/// El estado se guarda en el teléfono para no mostrar anuncios a un usuario
/// Pro mientras la tienda responde. Un pago único no se revoca al arrancar.
class Pro {
  Pro._();

  static final instance = Pro._();
  static const _key = 'is_pro';

  /// Si el usuario tiene la versión Pro.
  final active = ValueNotifier<bool>(false);

  /// Producto tal como lo devuelve la tienda, con el precio local.
  final product = ValueNotifier<ProductDetails?>(null);

  bool _storeAvailable = false;
  bool get storeAvailable => _storeAvailable;

  final _messages = StreamController<ProMessage>.broadcast();
  Stream<ProMessage> get messages => _messages.stream;

  StreamSubscription<List<PurchaseDetails>>? _subscription;
  Timer? _restoreTimeout;

  /// Estado guardado: instantáneo y funciona sin red. Se espera antes de
  /// dibujar la app para no mostrar anuncios a un usuario Pro.
  Future<void> loadCached() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      active.value = prefs.getBool(_key) ?? false;
    } on Object {
      // Sin preferencias, se asume la versión gratuita.
    }
  }

  /// Conecta con Google Play, carga el producto y restaura compras previas
  /// (reinstalación o teléfono nuevo). Se llama en segundo plano.
  Future<void> connect() async {
    final store = InAppPurchase.instance;
    _storeAvailable = await store.isAvailable();
    if (!_storeAvailable) return;
    _subscription ??= store.purchaseStream.listen(
      (purchases) => purchases.forEach(_handle),
      onError: (Object error) => debugPrint('Compras: $error'),
    );
    final response = await store.queryProductDetails({kProLifetimeId});
    if (response.productDetails.isNotEmpty) {
      product.value = response.productDetails.first;
    }
    await store.restorePurchases();
  }

  Future<void> _handle(PurchaseDetails purchase) async {
    if (purchase.productID != kProLifetimeId) return;
    switch (purchase.status) {
      case PurchaseStatus.pending:
        _messages.add(ProMessage.pending);
      case PurchaseStatus.purchased:
        await _grant();
        _messages.add(ProMessage.purchased);
      case PurchaseStatus.restored:
        final wasActive = active.value;
        await _grant();
        // Al arrancar se restaura en silencio; solo se avisa si el usuario
        // lo pidió o si recupera la versión Pro en este momento.
        if (_restoreTimeout != null || !wasActive) {
          _messages.add(ProMessage.restored);
        }
        _restoreTimeout?.cancel();
        _restoreTimeout = null;
      case PurchaseStatus.error:
        _messages.add(ProMessage.error);
      case PurchaseStatus.canceled:
        break;
    }
    if (purchase.pendingCompletePurchase) {
      await InAppPurchase.instance.completePurchase(purchase);
    }
  }

  Future<void> _grant() async {
    await setActive(true);
  }

  /// Guarda el estado Pro. Público para pruebas.
  @visibleForTesting
  Future<void> setActive(bool value) async {
    active.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_key, value);
    } on Object {
      // El estado sigue aplicado en esta sesión.
    }
  }

  Future<void> buy() async {
    final details = product.value;
    if (!_storeAvailable || details == null) {
      _messages.add(ProMessage.unavailable);
      return;
    }
    await InAppPurchase.instance.buyNonConsumable(
      purchaseParam: PurchaseParam(productDetails: details),
    );
  }

  /// Restaura la compra. Si la tienda no devuelve nada, se avisa.
  Future<void> restore() async {
    if (!_storeAvailable) {
      _messages.add(ProMessage.unavailable);
      return;
    }
    _restoreTimeout?.cancel();
    _restoreTimeout = Timer(const Duration(seconds: 8), () {
      _restoreTimeout = null;
      if (!active.value) _messages.add(ProMessage.notFound);
    });
    await InAppPurchase.instance.restorePurchases();
  }
}
