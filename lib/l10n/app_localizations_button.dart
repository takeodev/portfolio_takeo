import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Language switcher: two flags, the active one highlighted.
class AppLocalizationsButton extends StatelessWidget {
  const AppLocalizationsButton({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.watch<AppLocalizationsController>();
    final aL = AppLocalizations.of(context)!;
    final isPt = language.locale.languageCode == 'pt';

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _FlagButton(asset: 'br', tooltip: aL.language_pt, selected: isPt, onTap: () => language.changeLocale('pt-BR')),
        SizedBox(width: context.w(1)),
        _FlagButton(asset: 'us', tooltip: aL.language_en, selected: !isPt, onTap: () => language.changeLocale('en-US')),
      ],
    );
  }
}

class _FlagButton extends StatefulWidget {
  const _FlagButton({required this.asset, required this.tooltip, required this.selected, required this.onTap});
  final String asset;
  final String tooltip;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_FlagButton> createState() => _FlagButtonState();
}

class _FlagButtonState extends State<_FlagButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.tooltip,
      excludeSemantics: true,
      child: Tooltip(
        message: widget.tooltip,
        excludeFromSemantics: true,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hover = true),
          onExit: (_) => setState(() => _hover = false),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            onTap: widget.onTap,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: widget.selected || _hover ? 1 : 0.55,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(color: widget.selected ? AppColors.accent : Colors.transparent, width: 1.5),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: SizedBox(
                    height: context.icon(5),
                    width: context.icon(7.5),
                    child: SvgPicture.asset('assets/flags/${widget.asset}.svg', fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
