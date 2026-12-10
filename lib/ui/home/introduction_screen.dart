import 'package:flutter/material.dart';
import 'package:portfolio_takeo/brain/tour.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/app_button.dart';
import 'package:portfolio_takeo/widgets/profile_image.dart';
import 'package:portfolio_takeo/widgets/stat_badge.dart';
import 'package:provider/provider.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class IntroductionScreen extends StatelessWidget {
  const IntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final language = context.watch<AppLocalizationsController>();

    return Row(
      children: [
        if (context.isLarge) const ProfileImage(),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!context.isLarge) ...[const ProfileImage(), SizedBox(height: context.mix(2.5))],
              _AvailabilityPill(text: aL.available),
              SizedBox(height: context.mix(1.5)),
              Semantics(
                header: true,
                headingLevel: 1,
                container: true,
                child: Text.rich(
                  TextSpan(
                    text: '${aL.presentation} ',
                    children: [
                      // An icon, not an emoji: emojis make Flutter Web download a font from Google.
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Icon(Icons.waving_hand_rounded, color: AppColors.warning, size: context.text.display.fontSize),
                      ),
                    ],
                  ),
                  style: context.text.display,
                ),
              ),
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (b) => AppGradients.text.createShader(b),
                child: Text(aL.profession, style: context.text.displayAccent),
              ),
              SizedBox(height: context.mix(2)),
              Text(aL.about_me(yearsOfExperience()), style: context.text.lead),
              SizedBox(height: context.mix(2.5)),
              Wrap(
                spacing: context.mix(3),
                runSpacing: context.mix(1.5),
                children: [
                  StatBadge(value: '${yearsOfExperience()}+', label: aL.stat_years),
                  StatBadge(value: '3', label: aL.stat_products),
                  StatBadge(value: '2', label: aL.stat_packages),
                ],
              ),
              SizedBox(height: context.mix(3)),
              Wrap(
                spacing: context.mix(1.5),
                runSpacing: context.mix(1.5),
                children: [
                  AppButton(
                    text: aL.view_projects,
                    icon: Icon(Icons.arrow_downward_rounded, color: Colors.white, size: context.icon(4.5)),
                    onTap: () => context.read<SectionController>().goTo(2),
                  ),
                  AppButton(
                    key: tourKeys[TourId.resume],
                    primary: false,
                    text: aL.download_resume,
                    icon: Icon(Icons.download_rounded, color: AppColors.textSecondary, size: context.icon(4.5)),
                    onTap: () => openUrl(language.locale.languageCode == 'pt' ? kTxtBRResumeUrl : kTxtUSResumeUrl),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AvailabilityPill extends StatelessWidget {
  const _AvailabilityPill({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.mix(1.2), vertical: context.mix(0.5)),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
          ),
          SizedBox(width: context.mix(0.8)),
          Flexible(
            child: Text(
              text,
              style: context.text.chip.copyWith(color: AppColors.success, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
