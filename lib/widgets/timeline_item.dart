import 'package:flutter/material.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/tag_chip.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// One step of the experience timeline: gradient dot + vertical line on the left, period chip, role, company and a short text.
class TimelineItem extends StatelessWidget {
  const TimelineItem({
    super.key,
    required this.period,
    required this.role,
    required this.company,
    required this.text,
    this.current = false,
    this.last = false,
  });
  final String period;
  final String role;
  final String company;
  final String text;
  final bool current;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final dot = context.mix(1.6).clamp(14.0, 24.0);
    return Semantics(
      container: true,
      label: '$period, $role, $company. $text',
      child: ExcludeSemantics(
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: dot + 8,
                child: Column(
                  children: [
                    Container(
                      width: dot,
                      height: dot,
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppGradients.button,
                        boxShadow: current ? AppShadows.glow(AppColors.accent, strength: 0.6) : null,
                      ),
                    ),
                    if (!last) Expanded(child: Container(width: 2, margin: const EdgeInsets.symmetric(vertical: 6), color: AppColors.border)),
                  ],
                ),
              ),
              SizedBox(width: context.mix(1.6)),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: last ? 0 : context.mix(3)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TagChip(period, color: current ? AppColors.success : AppColors.accent),
                      SizedBox(height: context.mix(0.9)),
                      Text(role, style: context.text.h2),
                      SizedBox(height: context.mix(0.3)),
                      Text(company, style: context.text.bodyStrong.copyWith(color: AppColors.link)),
                      SizedBox(height: context.mix(0.8)),
                      Text(text, style: context.text.body),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
