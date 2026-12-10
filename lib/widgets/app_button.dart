import 'package:flutter/material.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// The only button of the site. [primary] = gradient fill; otherwise outlined.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
    this.primary = true,
    this.dense = false,
    this.loading = false,
  });
  final String text;
  final VoidCallback? onTap;
  final Widget? icon;
  final bool primary;
  final bool dense;

  /// Shows a spinner instead of the icon and ignores taps (prevents double submits).
  final bool loading;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _active = false; // hover or keyboard focus

  @override
  Widget build(BuildContext context) {
    final pad = EdgeInsets.symmetric(horizontal: context.mix(widget.dense ? 1.4 : 2), vertical: context.mix(widget.dense ? 0.7 : 1.1));
    final radius = BorderRadius.circular(AppRadius.md);

    return Semantics(
      button: true,
      label: widget.text,
      excludeSemantics: true,
      child: Align(
        alignment: Alignment.centerLeft,
        widthFactor: 1,
        heightFactor: 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          transform: Matrix4.translationValues(0, _active ? -2 : 0, 0),
          decoration: BoxDecoration(
            borderRadius: radius,
            gradient: widget.primary ? AppGradients.button : null,
            color: widget.primary ? null : (_active ? AppColors.surfaceHigh : Colors.transparent),
            border: widget.primary ? null : Border.all(color: _active ? AppColors.accent : AppColors.borderStrong, width: 1.5),
            boxShadow: widget.primary ? AppShadows.glow(AppColors.primary, strength: _active ? 0.55 : 0.3) : null,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: radius,
              onTap: widget.loading ? null : widget.onTap,
              onHover: (v) => setState(() => _active = v),
              onFocusChange: (v) => setState(() => _active = v),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: pad,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.text, style: context.text.button.copyWith(color: widget.primary ? Colors.white : null)),
                      if (widget.loading) ...[
                        SizedBox(width: context.mix(0.9)),
                        const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white)),
                      ] else if (widget.icon != null) ...[
                        SizedBox(width: context.mix(0.9)),
                        widget.icon!,
                      ],
                    ],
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
