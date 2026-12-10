import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/tag_chip.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Technology group card: gradient icon tile, subtitle, a watermark icon and a spotlight that follows the pointer.
/// The first item is the core one and is shown highlighted.
class SkillCard extends StatefulWidget {
  const SkillCard({super.key, required this.icon, required this.title, required this.subtitle, required this.items, this.text});
  final FaIconData icon;
  final String title;
  final String subtitle;
  final List<String> items;

  /// Optional paragraph under the header (used by the "how it all started" card).
  final String? text;

  @override
  State<SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<SkillCard> {
  Offset? _pointer; // null = not hovering

  @override
  Widget build(BuildContext context) {
    final hover = _pointer != null;

    return MouseRegion(
      onHover: (e) => setState(() => _pointer = e.localPosition),
      onExit: (_) => setState(() => _pointer = null),
      child: LayoutBuilder(
        builder: (context, c) {
          final size = Size(c.maxWidth, c.hasBoundedHeight ? c.maxHeight : 200);
          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            transform: Matrix4.translationValues(0, hover ? -4 : 0, 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              gradient: hover ? AppGradients.brand : null,
              color: hover ? null : AppColors.border,
              boxShadow: hover ? AppShadows.glow(AppColors.primary, strength: 0.4) : AppShadows.card,
            ),
            padding: const EdgeInsets.all(1.5), // gradient border on hover
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg - 1),
              child: Stack(
                children: [
                  Positioned.fill(child: ColoredBox(color: AppColors.surface)),
                  // Spotlight under the pointer.
                  Positioned.fill(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: hover ? 1 : 0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment(
                              ((_pointer?.dx ?? 0) / size.width) * 2 - 1,
                              ((_pointer?.dy ?? 0) / (size.height == 0 ? 1 : size.height)) * 2 - 1,
                            ),
                            radius: 0.9,
                            colors: [AppColors.primary.withValues(alpha: 0.28), Colors.transparent],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Watermark icon.
                  Positioned(
                    right: -context.mix(1.5),
                    bottom: -context.mix(2),
                    child: ShaderMask(
                      blendMode: BlendMode.srcIn,
                      shaderCallback: (b) => AppGradients.brand.createShader(b),
                      child: FaIcon(
                        widget.icon,
                        size: context.icon(22),
                        color: Colors.white.withValues(alpha: hover ? 0.14 : 0.07),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(context.mix(2.2)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(context.mix(1.1)),
                              decoration: BoxDecoration(
                                gradient: AppGradients.button,
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                boxShadow: AppShadows.glow(AppColors.primary, strength: hover ? 0.55 : 0.3),
                              ),
                              child: FaIcon(widget.icon, color: Colors.white, size: context.icon(5)),
                            ),
                            SizedBox(width: context.mix(1.4)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(widget.title, style: context.text.h2),
                                  SizedBox(height: context.mix(0.3)),
                                  Text(widget.subtitle, style: context.text.small),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (widget.text != null) ...[SizedBox(height: context.mix(1.6)), Text(widget.text!, style: context.text.body)],
                        SizedBox(height: context.mix(1.8)),
                        Wrap(
                          spacing: context.mix(0.8),
                          runSpacing: context.mix(0.8),
                          children: [
                            for (var i = 0; i < widget.items.length; i++) i == 0 ? _CoreChip(widget.items[i]) : TagChip(widget.items[i]),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CoreChip extends StatelessWidget {
  const _CoreChip(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.mix(1.1), vertical: context.mix(0.45)),
      decoration: BoxDecoration(
        gradient: AppGradients.button,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        boxShadow: AppShadows.glow(AppColors.primary, strength: 0.3),
      ),
      child: Text(
        text,
        style: context.text.chip.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
