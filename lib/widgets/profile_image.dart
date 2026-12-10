import 'package:flutter/material.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class ProfileImage extends StatelessWidget {
  const ProfileImage({super.key, this.size = 20});
  final double size;

  @override
  Widget build(BuildContext context) {
    final side = context.diag(size);
    final frame = context.mix(size >= 20 ? 0.9 : 0.4);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.mix(2)),
        child: Container(
          height: side,
          width: side,
          padding: EdgeInsets.all(frame),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg + 10),
            gradient: AppGradients.brand,
            boxShadow: AppShadows.glow(AppColors.primary, strength: 0.45),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg + 4),
            child: Image.asset('assets/images/profile.webp', fit: BoxFit.cover, semanticLabel: AppLocalizations.of(context)?.profile_alt),
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
