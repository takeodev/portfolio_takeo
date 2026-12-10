import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RendererBinding;
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/brain/theme_controller.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/main.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:provider/provider.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

double contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return (la > lb ? la + .05 : lb + .05) / (la > lb ? lb + .05 : la + .05);
}

void main() {
  tearDown(() => AppColors.light = false);

  for (final light in [false, true]) {
    test('text colors keep WCAG AA contrast (4.5:1) on every surface (${light ? 'light' : 'dark'})', () {
      AppColors.light = light;
      final surfaces = [AppColors.bg, AppColors.surface, AppColors.surfaceHigh];
      final texts = {
        'textPrimary': AppColors.textPrimary,
        'textSecondary': AppColors.textSecondary,
        'textMuted': AppColors.textMuted,
        'accent': AppColors.accent,
        'link': AppColors.link,
        'success': AppColors.success,
        'error': AppColors.error,
        'warning': AppColors.warning,
        // Every stop of the gradient used for text.
        for (final (i, c) in AppGradients.text.colors.indexed) 'gradient text #$i': c,
      };
      for (final MapEntry(key: name, value: color) in texts.entries) {
        for (final s in surfaces) {
          expect(contrast(color, s), greaterThanOrEqualTo(4.5), reason: '$name on ${s.toARGB32().toRadixString(16)}');
        }
      }
    });
  }

  testWidgets('screen readers get named landmarks, one theme button and a selected language', (tester) async {
    final handle = tester.ensureSemantics();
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
    await tester.pump(const Duration(milliseconds: 3200));
    await tester.pump(const Duration(seconds: 1));

    expect(find.bySemanticsLabel('Main menu'), findsOneWidget, reason: 'navigation landmark');
    expect(find.bySemanticsLabel('Switch to the light theme'), findsOneWidget, reason: 'name must not be duplicated by the tooltip');
    expect(find.bySemanticsLabel('Skills'), findsWidgets, reason: 'section region');
    expect(tester.getSemantics(find.bySemanticsLabel('Switch to English')).getSemanticsData().flagsCollection.isSelected, Tristate.isTrue);
    // Sections not scrolled into view yet (opacity 0) must still be readable.
    final tree = RendererBinding.instance.renderViews.first.owner!.semanticsOwner!.rootSemanticsNode!.toStringDeep();
    expect(tree, contains('Got a project'), reason: 'last section readable before scrolling');
    expect(tester.takeException(), isNull);
    handle.dispose();
  });
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
