import 'package:flutter_test/flutter_test.dart';
import 'package:stacked_card_carousel/stacked_card_carousel.dart';
import 'package:stacked_card_carousel_example/main.dart';

void main() {
  testWidgets('carousel smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    // the app bar title renders
    expect(find.text('Stacked card carousel'), findsOneWidget);

    // the carousel itself is in the tree
    expect(find.byType(StackedCardCarousel), findsOneWidget);

    // at least the first fancy card content is visible
    expect(find.text('Say hello to planets!'), findsWidgets);
  });
}
