import 'package:algebra_boleana/ads.dart';
import 'package:algebra_boleana/main.dart';
import 'package:algebra_boleana/pro.dart';
import 'package:algebra_boleana/pro_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    Pro.instance.active.value = false;
    useSpanish();
  });

  group('intersticial', () {
    final now = DateTime(2026, 12, 7, 12);

    test('no aparece antes del tercer resultado', () {
      for (final results in [0, 1, 2]) {
        expect(
          Ads.shouldShowInterstitial(
            results: results,
            lastShown: null,
            now: now,
          ),
          isFalse,
        );
      }
      expect(
        Ads.shouldShowInterstitial(results: 3, lastShown: null, now: now),
        isTrue,
      );
    });

    test('respeta tres minutos entre uno y otro', () {
      bool after(Duration gap) => Ads.shouldShowInterstitial(
        results: 10,
        lastShown: now.subtract(gap),
        now: now,
      );
      expect(after(const Duration(minutes: 2, seconds: 59)), isFalse);
      expect(after(const Duration(minutes: 3)), isTrue);
    });
  });

  test('el estado Pro se guarda y se recupera', () async {
    await Pro.instance.setActive(true);
    Pro.instance.active.value = false;
    await Pro.instance.loadCached();
    expect(Pro.instance.active.value, isTrue);
  });

  testWidgets('la pantalla Pro ofrece la compra y cambia al comprarla', (
    tester,
  ) async {
    await tester.pumpWidget(localizedApp(const ProScreen()));
    expect(find.text('Estudia sin anuncios'), findsOneWidget);
    expect(find.text('Pago único, sin suscripción'), findsOneWidget);

    // Sin Google Play (como en las pruebas) se avisa en lugar de fallar.
    await tester.tap(find.text('Comprar BoolLab Pro'));
    await tester.pump();
    expect(find.textContaining('Google Play no está disponible'), findsOne);

    await Pro.instance.setActive(true);
    await tester.pump();
    expect(find.text('Ya tienes BoolLab Pro'), findsOneWidget);
    expect(find.text('Comprar BoolLab Pro'), findsNothing);
    expect(find.text('Restaurar compra'), findsNothing);
  });

  testWidgets('la pantalla Pro está traducida', (tester) async {
    await tester.pumpWidget(
      localizedApp(const ProScreen(), locale: const Locale('pt')),
    );
    expect(find.text('Estude sem anúncios'), findsOneWidget);
    expect(find.text('Restaurar compra'), findsOneWidget);
  });

  testWidgets('el menú abre la versión Pro y la política', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await tester.tap(find.byTooltip('Más opciones'));
    await tester.pumpAndSettle();
    expect(find.text('Política de privacidad'), findsOneWidget);
    // Sin consentimiento requerido no se ofrece la privacidad de anuncios.
    expect(find.text('Privacidad de anuncios'), findsNothing);

    await tester.tap(find.text('BoolLab Pro'));
    await tester.pumpAndSettle();
    expect(find.byType(ProScreen), findsOneWidget);
    expect(privacyPolicyUrl.toString(), endsWith('/politicas/boollab'));
  });

  testWidgets('sin AdMob iniciado el banner no ocupa espacio', (tester) async {
    await tester.pumpWidget(
      localizedApp(const Scaffold(bottomNavigationBar: AdBanner())),
    );
    await tester.pump();
    expect(tester.getSize(find.byType(AdBanner)).height, 0);
  });
}
