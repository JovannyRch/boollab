import 'package:algebra_boleana/engagement.dart';
import 'package:algebra_boleana/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_app.dart';

void main() {
  var reviews = 0;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    reviews = 0;
    Engagement.requestReview = () async => reviews++;
    useSpanish();
  });

  test('pide la calificación solo en los resultados elegidos', () async {
    final asked = <int>[];
    for (var result = 1; result <= 100; result++) {
      final before = reviews;
      await Engagement.instance.resultSeen();
      if (reviews > before) asked.add(result);
    }
    expect(asked, [5, 25, 80]);
  });

  test('la primera apertura se guarda una sola vez', () async {
    SharedPreferences.setMockInitialValues({
      'first_open': '2026-12-01T10:00:00.000Z',
    });
    await Engagement.instance.load();
    expect(Engagement.instance.firstOpen, DateTime.utc(2026, 12, 1, 10));
    expect(Engagement.instance.isFounder(DateTime.utc(2027, 3, 1)), isTrue);
    expect(Engagement.instance.isFounder(DateTime.utc(2026, 11, 1)), isFalse);

    SharedPreferences.setMockInitialValues({});
    await Engagement.instance.load();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('first_open'), isNotNull);
  });

  testWidgets('volver de una solución cuenta para la calificación', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'results_seen': 4});
    await tester.pumpWidget(const BooleanApp());
    await tester.enterText(find.byType(TextField), 'A + AB');
    await tester.tap(find.text('Resolver paso a paso'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(reviews, 1);
  });

  testWidgets('el menú ofrece la política de privacidad', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await tester.tap(find.byTooltip('Más opciones'));
    await tester.pumpAndSettle();
    expect(find.text('Política de privacidad'), findsOneWidget);
    expect(privacyPolicyUrl.toString(), endsWith('/politicas/boollab'));
  });
}
