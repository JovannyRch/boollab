import 'package:algebra_boleana/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_app.dart';

void main() {
  setUp(useSpanish);

  testWidgets('home exposes the solver and tools', (tester) async {
    await tester.pumpWidget(const BooleanApp());

    expect(find.text('Resolver paso a paso'), findsOneWidget);

    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'AB');
    tester.widget<TextField>(find.byType(TextField)).controller!.selection =
        const TextSelection.collapsed(offset: 1);
    await tester.tap(find.bySemanticsLabel('Negación'));

    expect(find.text('A¬B'), findsOneWidget);
    await tester.tap(find.text('Resolver paso a paso'));
    await tester.pumpAndSettle();

    expect(find.text('Solución'), findsOneWidget);
    expect(find.text('f = A·¬B'), findsWidgets);
    expect(find.text('Suma de productos mínima (SOP)'), findsOneWidget);
  });

  testWidgets('opens a Karnaugh map in Gray order', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await tester.enterText(find.byType(TextField), 'A+B+C');
    await tester.scrollUntilVisible(
      find.text('Mapa de Karnaugh'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Mapa de Karnaugh'));
    await tester.pumpAndSettle();

    expect(find.text('Orden Gray'), findsOneWidget);
    expect(find.text('00'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('m(4, 5, 6, 7)  →  A'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('m(4, 5, 6, 7)  →  A'), findsOneWidget);
  });

  testWidgets('creates and edits an empty Karnaugh map', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await tester.scrollUntilVisible(
      find.text('Mapa de Karnaugh'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Mapa de Karnaugh'));
    await tester.pumpAndSettle();

    expect(find.text('Crear mapa vacío'), findsOneWidget);
    await tester.tap(find.text('3 variables'));
    await tester.pumpAndSettle();

    final zero = find.bySemanticsLabel(
      RegExp(r'Minterm 0, A=0, B=0, C=0, valor 0'),
    );
    expect(zero, findsOneWidget);
    await tester.tap(zero);
    await tester.pump();
    expect(
      find.bySemanticsLabel(RegExp(r'Minterm 0, A=0, B=0, C=0, valor 1')),
      findsOneWidget,
    );

    await tester.tap(
      find.bySemanticsLabel(RegExp(r'Minterm 0, A=0, B=0, C=0, valor 1')),
    );
    await tester.pump();
    expect(
      find.bySemanticsLabel(RegExp(r'Minterm 0.+valor X, no importa')),
      findsOneWidget,
    );
    expect(find.text('f = Σm() + X(0)'), findsOneWidget);
  });

  testWidgets('opens a five-variable map and switches to POS', (tester) async {
    await tester.pumpWidget(const BooleanApp());
    await tester.scrollUntilVisible(
      find.text('Mapa de Karnaugh'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Mapa de Karnaugh'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('5 variables'));
    await tester.tap(find.text('5 variables'));
    await tester.pumpAndSettle();

    expect(find.text('000'), findsOneWidget);
    expect(find.text('SOP · unos'), findsOneWidget);
    await tester.tap(find.text('POS · ceros'));
    await tester.pump();
    expect(find.textContaining('f = ΠM(0, 1, 2'), findsOneWidget);
  });
}
