import 'package:flutter/material.dart';
import 'package:portfolio_takeo/widgets/brand_icon.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Round icon link ([label] null) or a "label ... icon @handle" row used in the side menu.
class SocialButton extends StatelessWidget {
  const SocialButton({super.key, required this.icon, required this.url, required this.semanticLabel, this.label, this.urlText});

  final Brand icon;
  final String url;
  final String semanticLabel;
  final String? label;
  final String? urlText;

  @override
  Widget build(BuildContext context) {
    final Widget content;
    if (label != null) {
      content = Padding(
        padding: EdgeInsets.symmetric(vertical: context.mix(0.8)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label!, style: context.text.bodyStrong),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                BrandIcon(icon, color: AppColors.textPrimary, size: context.icon(4)),
                if (urlText != null)
                  Padding(
                    padding: EdgeInsets.only(left: context.w(1)),
                    child: Text(urlText!, style: context.text.link),
                  ),
              ],
            ),
          ],
        ),
      );
    } else {
      content = Container(
        padding: EdgeInsets.all(context.mix(1.1)),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.borderStrong),
        ),
        child: BrandIcon(icon, color: AppColors.textPrimary, size: context.icon(4.5)),
      );
    }

    return Semantics(
      link: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: InkWell(customBorder: label == null ? const CircleBorder() : null, onTap: () => openUrl(url), child: content),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
