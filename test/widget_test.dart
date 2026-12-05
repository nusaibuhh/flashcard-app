import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pixel_study/main.dart';

void main() {
  testWidgets('Landing page renders and navigates to Dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PixelStudyApp());
    await tester.pump();

    expect(find.text('Study smarter,\nremember longer.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('I have an account'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Hi, Pixel Learner! 👋'), findsOneWidget);
    expect(find.text("Today's Goal"), findsOneWidget);
    expect(find.text('12 / 20'), findsOneWidget);
    expect(find.text('Due for Review'), findsOneWidget);
    expect(find.text('23'), findsOneWidget);
    expect(find.text('Your Decks'), findsOneWidget);
    expect(find.text('PMP Fundamentals'), findsOneWidget);
    expect(find.text('AWS Cloud Practitioner'), findsOneWidget);
    expect(find.text('CPA – Audit'), findsOneWidget);
  });

  testWidgets('Adding a deck updates the dashboard list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PixelStudyApp());
    await tester.pump();

    await tester.tap(find.text('Get Started'));
    await tester.pump(const Duration(milliseconds: 350));

    await tester.tap(find.text('New Deck'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Deck Title'),
      'ITIL 4 Foundation',
    );
    await tester.tap(find.text('Add Deck'));
    await tester.pumpAndSettle();

    expect(find.text('ITIL 4 Foundation'), findsOneWidget);
  });

  testWidgets('Dashboard renders cleanly at desktop width without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PixelStudyApp());
    await tester.pump();

    await tester.tap(find.text('Get Started'));
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('PixelStudy'), findsOneWidget);
    expect(find.text('Landing Page'), findsOneWidget);
    expect(find.text('PMP Fundamentals'), findsOneWidget);
  });
}
