import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'pro.dart';

/// Anuncios de AdMob: consentimiento (UMP), banner e intersticial.
///
/// Nada se carga hasta llamar a [start] desde `main()`; las pruebas nunca lo
/// llaman, así que ahí los anuncios simplemente no aparecen.
class Ads {
  /// Con true se usan los anuncios de prueba de Google. Pasar a false solo
  /// cuando los IDs de producción de abajo y el APPLICATION_ID del
  /// AndroidManifest sean los de BoolLab.
  static const testAds = true;

  static const _testBanner = 'ca-app-pub-3940256099942544/9214589741';
  static const _testInterstitial = 'ca-app-pub-3940256099942544/1033173712';

  // IDs de producción de BoolLab (AdMob). Reemplazar al crearlos.
  static const _prodBanner = 'ca-app-pub-4665787383933447/XXXXXXXXXX';
  static const _prodInterstitial = 'ca-app-pub-4665787383933447/XXXXXXXXXX';

  static String get bannerId => testAds ? _testBanner : _prodBanner;
  static String get interstitialId =>
      testAds ? _testInterstitial : _prodInterstitial;

  static final _ready = Completer<void>();
  static bool _starting = false;

  /// Se completa cuando hay consentimiento y el SDK ya inició.
  static Future<void> get ready => _ready.future;

  /// Si el usuario debe poder cambiar su consentimiento desde la app.
  static final privacyOptionsRequired = ValueNotifier<bool>(false);

  /// Pide el consentimiento si hace falta e inicia el SDK. No bloquea el
  /// arranque: `main()` no lo espera.
  static Future<void> start() async {
    if (_starting || Pro.instance.active.value) return;
    _starting = true;
    final updated = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () => ConsentForm.loadAndShowConsentFormIfRequired((error) {
        if (error != null) debugPrint('Consentimiento: ${error.message}');
        updated.complete();
      }),
      (error) {
        // Sin red se sigue con el consentimiento guardado, si lo hay.
        debugPrint('Consentimiento: ${error.message}');
        updated.complete();
      },
    );
    await updated.future;
    await _refreshPrivacyOptions();
    await _initializeIfAllowed();
  }

  static Future<void> _refreshPrivacyOptions() async {
    privacyOptionsRequired.value =
        await ConsentInformation.instance
            .getPrivacyOptionsRequirementStatus() ==
        PrivacyOptionsRequirementStatus.required;
  }

  static Future<void> _initializeIfAllowed() async {
    if (_ready.isCompleted) return;
    if (!await ConsentInformation.instance.canRequestAds()) return;
    await MobileAds.instance.initialize();
    _ready.complete();
    _loadInterstitial();
  }

  /// Formulario para cambiar el consentimiento (botón en el menú).
  static Future<void> showPrivacyOptions() async {
    await ConsentForm.showPrivacyOptionsForm((error) {
      if (error != null) debugPrint('Privacidad: ${error.message}');
    });
    await _refreshPrivacyOptions();
    await _initializeIfAllowed();
  }

  // ─── Intersticial ─────────────────────────────────────────────────────────

  /// Separación mínima entre dos intersticiales.
  static const interstitialGap = Duration(minutes: 3);

  /// Resultados vistos antes del primer intersticial de la sesión.
  static const resultsBeforeFirst = 3;

  static InterstitialAd? _interstitial;
  static DateTime? _lastShown;
  static int _results = 0;

  static void _loadInterstitial() {
    if (Pro.instance.active.value) return;
    InterstitialAd.load(
      adUnitId: interstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitial = ad,
        onAdFailedToLoad: (error) => debugPrint('Intersticial: $error'),
      ),
    );
  }

  /// Si corresponde mostrar un intersticial al salir de un resultado.
  /// Nunca en medio de una tarea: solo al volver al inicio.
  static bool shouldShowInterstitial({
    required int results,
    required DateTime? lastShown,
    required DateTime now,
  }) {
    if (results < resultsBeforeFirst) return false;
    return lastShown == null || now.difference(lastShown) >= interstitialGap;
  }

  /// Se llama al volver de un resultado (solución o mapa de Karnaugh).
  static void resultClosed() {
    _results++;
    final ad = _interstitial;
    if (ad == null || Pro.instance.active.value) return;
    final now = DateTime.now();
    if (!shouldShowInterstitial(
      results: _results,
      lastShown: _lastShown,
      now: now,
    )) {
      return;
    }
    _interstitial = null;
    _lastShown = now;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _loadInterstitial();
      },
    );
    ad.show();
  }
}

/// Banner adaptativo para el pie de una pantalla. No ocupa espacio mientras
/// no haya anuncio o si el usuario es Pro.
class AdBanner extends StatefulWidget {
  const AdBanner({super.key});

  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  BannerAd? _banner;
  bool _loaded = false;
  int? _width;

  Future<void> _load(int width) async {
    _width = width;
    await Ads.ready;
    if (!mounted || Pro.instance.active.value) return;
    final size =
        await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width) ??
        AdSize.banner;
    if (!mounted) return;
    _banner = BannerAd(
      adUnitId: Ads.bannerId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('Banner: $error');
          ad.dispose();
          _banner = null;
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _banner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: Pro.instance.active,
      builder: (context, pro, _) {
        if (pro) return const SizedBox.shrink();
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth.truncate();
            if (_width == null && width > 0) _load(width);
            final banner = _banner;
            if (!_loaded || banner == null) return const SizedBox.shrink();
            return SafeArea(
              top: false,
              child: SizedBox(
                width: banner.size.width.toDouble(),
                height: banner.size.height.toDouble(),
                child: AdWidget(ad: banner),
              ),
            );
          },
        );
      },
    );
  }
}
