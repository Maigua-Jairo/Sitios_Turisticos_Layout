import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_layout_tutorial/main.dart';

void main() {
  testWidgets('cards use the available space and show favorite counts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final Size cardSize = tester.getSize(find.byType(SitioCard).first);
    expect(cardSize.width, greaterThan(300));
    expect(cardSize.height, greaterThan(450));
    expect(find.text('41'), findsWidgets);

    await tester.tap(find.byIcon(Icons.star_border).first);
    await tester.pumpAndSettle();
    expect(find.text('42'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.star).first);
    await tester.pumpAndSettle();
    expect(find.text('42'), findsNothing);
  });
}
