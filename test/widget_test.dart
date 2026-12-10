import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/brain/theme_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/main.dart';
import 'package:portfolio_takeo/ui/home/home_screen.dart';
import 'package:provider/provider.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

void main() {
  for (final (size, light) in const [
    (Size(390, 800), false),
    (Size(820, 1100), false),
    (Size(1440, 900), false),
    (Size(390, 800), true),
    (Size(1440, 900), true),
  ]) {
    testWidgets('home renders without layout errors at ${size.width.toInt()}px${light ? ' (light)' : ''}', (tester) async {
      addTearDown(() => AppColors.light = false);
      tester.view.physicalSize = size;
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
      if (light) {
        // The toggle flips the mode and rebuilds everything: it must not throw.
        await tester.pump(const Duration(milliseconds: 3200));
        await tester.tap(find.byTooltip('Switch to the light theme'));
        await tester.pump();
      }
      await tester.pump(const Duration(milliseconds: 3200));
      await tester.pump(const Duration(seconds: 1));

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
