import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:portfolio_takeo/ui/palette/command_palette.dart';
import 'package:portfolio_takeo/ui/tour/tour_guide.dart';
import 'package:portfolio_takeo/brain/tour.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/brain/theme_controller.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_button.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/ui/navi_bar/navi_button.dart';
import 'package:provider/provider.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Fixed translucent top bar: logo, section links, language and WhatsApp. Below desktop width the links move to the side menu.
class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.onMenu});
  final VoidCallback onMenu;

  static double heightOf(BuildContext context) => context.byScreen<double>(mobile: 60, tablet: 68, desktop: 72, ultraWide: 76);

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final wide = context.isLarge;
    final h = heightOf(context);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          height: h,
          padding: EdgeInsets.symmetric(horizontal: context.mix(2)),
          decoration: BoxDecoration(
            color: AppColors.bg.withValues(alpha: 0.78),
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            role: SemanticsRole.navigation,
            label: aL.nav_label,
            child: Row(
              children: [
                if (!wide)
                  IconButton(
                    key: tourKeys[TourId.menu],
                    tooltip: aL.menu_open,
                    onPressed: onMenu,
                    icon: Icon(Icons.menu_rounded, color: AppColors.textPrimary),
                  ),
                Semantics(
                  button: true,
                  label: kTxtName,
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: () => context.read<SectionController>().goTo(0),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Image.asset('assets/images/logo.webp', height: h - 16),
                    ),
                  ),
                ),
                if (wide)
                  // The links shrink instead of overflowing when the window is narrow or the text scale is large.
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        key: tourKeys[TourId.menu],
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          NaviButton(text: aL.home, section: 0),
                          NaviButton(text: aL.skills, section: 1),
                          NaviButton(text: aL.projects, section: 2),
                          NaviButton(text: aL.experience, section: 3),
                          NaviButton(text: aL.contacts, section: 4),
                        ],
                      ),
                    ),
                  )
                else
                  const Spacer(),
                KeyedSubtree(key: tourKeys[TourId.language], child: const AppLocalizationsButton()),
                if (wide) const _PaletteButton(),
                const _TourButton(),
                KeyedSubtree(key: tourKeys[TourId.theme], child: const _ThemeToggle()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Opens the command palette (the same as Ctrl+K).
class _PaletteButton extends StatelessWidget {
  const _PaletteButton();

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context)!.palette_button;
    return Padding(
      padding: EdgeInsets.only(left: context.mix(1)),
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Semantics(
          button: true,
          label: label,
          excludeSemantics: true,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => CommandPalette.open(context),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borderStrong),
              ),
              child: Icon(Icons.search_rounded, color: AppColors.textPrimary, size: 24),
            ),
          ),
        ),
      ),
    );
  }
}

/// Starts the guided tour.
class _TourButton extends StatelessWidget {
  const _TourButton();

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context)!.tour_button;
    return Padding(
      padding: EdgeInsets.only(left: context.mix(1)),
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Semantics(
          button: true,
          label: label,
          excludeSemantics: true,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => TourGuide.start(context),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borderStrong),
              ),
              child: Icon(Icons.explore_outlined, color: AppColors.textPrimary, size: 24),
            ),
          ),
        ),
      ),
    );
  }
}

/// Light/dark switch. The icon shows the mode you will get.
class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle();

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final theme = context.watch<ThemeController>();
    final label = theme.light ? aL.theme_to_dark : aL.theme_to_light;
    return Padding(
      padding: EdgeInsets.only(left: context.mix(1)),
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Semantics(
          button: true,
          label: label,
          excludeSemantics: true,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: theme.toggle,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borderStrong),
              ),
              child: Icon(theme.light ? Icons.dark_mode_rounded : Icons.light_mode_rounded, color: AppColors.textPrimary, size: 24),
            ),
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
