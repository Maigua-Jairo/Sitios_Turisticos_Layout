import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_layout_tutorial/main.dart';

void main() {
  testWidgets('arrow buttons jump directly to the next card', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final ScrollableState scrollable = tester.state(
      find.byType(Scrollable).first,
    );
    final double cardWidth = tester.getSize(find.byType(SitioCard).first).width;

    expect(scrollable.position.pixels, 0);

    await tester.tap(find.byIcon(Icons.chevron_right));
    expect(scrollable.position.pixels, cardWidth);

    await tester.tap(find.byIcon(Icons.chevron_right));
    expect(scrollable.position.pixels, cardWidth * 2);

    await tester.tap(find.byIcon(Icons.chevron_left));
    expect(scrollable.position.pixels, cardWidth);
  });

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
