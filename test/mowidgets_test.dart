import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mowidgets/mowidgets.dart';

void main() {
  testWidgets('MoChatComposer switches from voice to send', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MoTheme.lightTheme(),
        home: Scaffold(body: MoChatComposer(onSendMessage: (_) {})),
      ),
    );

    expect(find.byIcon(Icons.mic_none_rounded), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.send_rounded), findsOneWidget);
  });

  testWidgets('MoSheetDragHandle lets modal sheets move with drag', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MoTheme.lightTheme(),
        home: Builder(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    showModalBottomSheet<void>(
                      context: context,
                      builder: (_) => const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [MoSheetDragHandle(), Text('Sheet body')],
                      ),
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Sheet body'), findsOneWidget);

    final body = find.text('Sheet body');
    final initialTop = tester.getTopLeft(body).dy;
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(MoSheetDragHandle)),
    );
    await gesture.moveBy(const Offset(0, 20));
    await tester.pump();
    await gesture.moveBy(const Offset(0, 20));
    await tester.pump();

    expect(tester.getTopLeft(body).dy, greaterThan(initialTop + 2));

    await gesture.up();
    await tester.pumpAndSettle();

    expect(find.text('Sheet body'), findsOneWidget);

    await tester.drag(find.byType(MoSheetDragHandle), const Offset(0, 180));
    await tester.pumpAndSettle();

    expect(find.text('Sheet body'), findsNothing);
  });

  testWidgets('MoTopSheet moves the whole sheet while dragging handle', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MoTheme.lightTheme(),
        home: Builder(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    showMoTopSheet<void>(
                      context: context,
                      builder: (_) => const Text('Top body'),
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final body = find.text('Top body');
    expect(body, findsOneWidget);

    final initialTop = tester.getTopLeft(body).dy;
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(MoSheetDragHandle)),
    );
    await gesture.moveBy(const Offset(0, -30));
    await tester.pump();
    await gesture.moveBy(const Offset(0, -30));
    await tester.pump();

    expect(tester.getTopLeft(body).dy, lessThan(initialTop - 8));

    await gesture.up();
    await tester.pumpAndSettle();

    expect(body, findsOneWidget);

    await tester.drag(find.byType(MoSheetDragHandle), const Offset(0, -90));
    await tester.pumpAndSettle();

    expect(body, findsNothing);
  });

  testWidgets('showMoBottomSheet resists upward drag and barrier dismisses', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MoTheme.lightTheme(),
        home: Builder(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    showMoBottomSheet<void>(
                      context: context,
                      builder: (_) => const Text('Bottom body'),
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final body = find.text('Bottom body');
    expect(body, findsOneWidget);

    final initialTop = tester.getTopLeft(body).dy;
    await tester.drag(find.byType(MoSheetDragHandle), const Offset(0, -80));
    await tester.pump();

    expect(
      tester.getTopLeft(body).dy,
      moreOrLessEquals(initialTop, epsilon: 1),
    );

    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(body, findsNothing);
  });

  testWidgets('showMoTopSheet resists downward drag and barrier dismisses', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MoTheme.lightTheme(),
        home: Builder(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    showMoTopSheet<void>(
                      context: context,
                      builder: (_) => const Text('Top barrier body'),
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final body = find.text('Top barrier body');
    expect(body, findsOneWidget);

    final initialTop = tester.getTopLeft(body).dy;
    await tester.drag(find.byType(MoSheetDragHandle), const Offset(0, 80));
    await tester.pump();

    expect(
      tester.getTopLeft(body).dy,
      moreOrLessEquals(initialTop, epsilon: 1),
    );

    await tester.tapAt(const Offset(20, 580));
    await tester.pumpAndSettle();

    expect(body, findsNothing);
  });
}
