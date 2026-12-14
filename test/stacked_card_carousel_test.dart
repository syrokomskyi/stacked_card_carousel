import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stacked_card_carousel/stacked_card_carousel.dart';

void main() {
  testWidgets('controller listener is stable across rebuilds and removed',
      (WidgetTester tester) async {
    final RecordingPageController controller = RecordingPageController();
    addTearDown(controller.dispose);

    Widget build() => MaterialApp(
          home: StackedCardCarousel(
            items: const <Widget>[SizedBox()],
            pageController: controller,
          ),
        );

    await tester.pumpWidget(build());
    final int listenersAfterFirstBuild = controller.addListenerCount;

    await tester.pumpWidget(build());
    expect(controller.addListenerCount, listenersAfterFirstBuild);

    await tester.pumpWidget(const SizedBox());
    expect(controller.removeListenerCount, listenersAfterFirstBuild);
  });

  testWidgets('controller can be replaced without duplicate listeners',
      (WidgetTester tester) async {
    final RecordingPageController first = RecordingPageController();
    final RecordingPageController second = RecordingPageController();
    addTearDown(first.dispose);
    addTearDown(second.dispose);

    Widget build(PageController controller) => MaterialApp(
          home: StackedCardCarousel(
            items: const <Widget>[SizedBox()],
            pageController: controller,
          ),
        );

    await tester.pumpWidget(build(first));
    await tester.pumpWidget(build(second));

    expect(first.removeListenerCount, 1);
    expect(second.addListenerCount, 1);

    await tester.pumpWidget(const SizedBox());
    expect(second.removeListenerCount, 1);
  });

  testWidgets('default controller lifecycle does not throw',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: StackedCardCarousel(items: const <Widget>[SizedBox()]),
    ));

    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
  });
}

class RecordingPageController extends PageController {
  int addListenerCount = 0;
  int removeListenerCount = 0;

  @override
  void addListener(VoidCallback listener) {
    addListenerCount++;
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    removeListenerCount++;
    super.removeListener(listener);
  }
}
