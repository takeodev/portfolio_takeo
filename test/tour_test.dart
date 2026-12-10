import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/brain/theme_controller.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/main.dart';
import 'package:provider/provider.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

void main() {
  testWidgets('tour opens, walks all steps with the keyboard and closes', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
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
    // Intro splash: skip it (a key press), then give its fade-out real frames.
    await tester.pump(const Duration(milliseconds: 300));
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    await tester.tap(find.byIcon(Icons.explore_outlined));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Welcome to my portfolio'), findsOneWidget);

    for (var i = 0; i < 9; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 1500));
      debugPrint(
        'step $i: ${find.byType(Text).evaluate().map((e) => (e.widget as Text).data).whereType<String>().where((t) => t.endsWith(" of 10")).toList()} ${find.text("Welcome to my portfolio").evaluate().length}',
      );
    }
    expect(find.text('WhatsApp'), findsWidgets);
    expect(find.text('Finish'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Finish'), findsNothing);
    await tester.pump(const Duration(seconds: 1));
    expect(tester.element(find.byType(MaterialApp)).read<SectionController>().scroll.position.pixels, 0, reason: 'back at the top of the page');
  });
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
