import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/brain/theme_controller.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/main.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:provider/provider.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

Future<void> _boot(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(() => AppColors.light = false);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppLocalizationsController()),
        ChangeNotifierProvider(create: (_) => SectionController()),
        ChangeNotifierProvider(create: (_) => ThemeController(light: false)),
      ],
      child: const MyApp(),
    ),
  );
  // Skip the intro splash (a key press), then give its fade-out real frames.
  await tester.pump(const Duration(milliseconds: 300));
  await tester.sendKeyEvent(LogicalKeyboardKey.space);
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _ctrlK(WidgetTester tester) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  testWidgets('Ctrl+K opens the palette; typing filters; Enter runs; Esc closes', (tester) async {
    await _boot(tester);

    await _ctrlK(tester);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Type a section or action…'), findsOneWidget);

    // Accent-insensitive search, no match message.
    await tester.enterText(find.byType(TextField), 'curriculo');
    await tester.pump();
    expect(find.text('Download Resume'), findsWidgets);
    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pump();
    expect(find.text('Nothing found.'), findsOneWidget);

    // Switching the theme from the palette.
    await tester.enterText(find.byType(TextField), 'theme');
    await tester.pump();
    expect(AppColors.light, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(TextField).evaluate().where((e) => (e.widget as TextField).decoration?.hintText != null).length, 0);
    expect(AppColors.light, isTrue);

    // Esc closes it.
    await _ctrlK(tester);
    expect(find.text('Type a section or action…'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Type a section or action…'), findsNothing);
  });

  testWidgets('a section command scrolls the page', (tester) async {
    await _boot(tester);
    final scroll = tester.element(find.byType(MaterialApp)).read<SectionController>().scroll;
    expect(scroll.position.pixels, 0);
    await _ctrlK(tester);
    await tester.enterText(find.byType(TextField), 'projects');
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 100)); // the scroll animation starts on this frame
    await tester.pump(const Duration(milliseconds: 900));
    expect(scroll.position.pixels, greaterThan(100));
  });
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
