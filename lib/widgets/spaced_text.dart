import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/animated_toast.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// "title ... value" row; tapping copies the value.
class SpacedText extends StatelessWidget {
  const SpacedText({super.key, required this.title, required this.text});
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$title $text',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        onTap: () async {
          await Clipboard.setData(ClipboardData(text: text));
          if (!context.mounted) return;
          AnimatedToast.show(context, AppLocalizations.of(context)!.copied);
        },
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.mix(0.8)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: context.text.bodyStrong),
              Text(text, style: context.text.small.copyWith(color: AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
