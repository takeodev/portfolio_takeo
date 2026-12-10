import 'package:flutter/material.dart';
import 'package:portfolio_takeo/brain/tour.dart';
import 'package:portfolio_takeo/widgets/brand_icon.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/app_button.dart';
import 'package:portfolio_takeo/widgets/section_title.dart';
import 'package:portfolio_takeo/widgets/skill_card.dart';
import 'package:portfolio_takeo/widgets/timeline_item.dart';
import 'package:provider/provider.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Short career timeline (a portfolio, not a résumé): the full details are one tap away in the PDF and on LinkedIn.
class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final pt = context.watch<AppLocalizationsController>().locale.languageCode == 'pt';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(key: tourKeys[TourId.experience], label: aL.experience, title: aL.experience_title),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: EdgeInsets.only(bottom: context.mix(3)),
            child: SkillCard(
              icon: Icons.lightbulb_outline,
              title: aL.exp_story_label,
              subtitle: aL.exp_story_sub,
              text: aL.exp_story,
              items: [aL.exp_tag_automation, 'Scripts', 'VBA / Excel', 'Web design'],
            ),
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TimelineItem(period: aL.exp1_period, role: aL.exp1_role, company: aL.exp1_company, text: aL.exp1_text, current: true),
              TimelineItem(period: aL.exp2_period, role: aL.exp2_role, company: aL.exp2_company, text: aL.exp2_text),
              TimelineItem(period: aL.exp3_period, role: aL.exp3_role, company: aL.exp3_company, text: aL.exp3_text),
              TimelineItem(period: aL.exp4_period, role: aL.exp4_role, company: aL.exp4_company, text: aL.exp4_text, last: true),
            ],
          ),
        ),
        SizedBox(height: context.mix(2.5)),
        Text(aL.exp_more, style: context.text.body),
        SizedBox(height: context.mix(1.5)),
        Wrap(
          spacing: context.mix(1.5),
          runSpacing: context.mix(1.5),
          children: [
            AppButton(
              primary: false,
              text: aL.download_resume,
              icon: Icon(Icons.download_rounded, color: AppColors.textSecondary, size: context.icon(4.5)),
              onTap: () => openUrl(pt ? kTxtBRResumeUrl : kTxtUSResumeUrl),
            ),
            AppButton(
              primary: false,
              text: 'LinkedIn',
              icon: BrandIcon(Brand.linkedin, color: AppColors.textSecondary, size: context.icon(4.5)),
              onTap: () => openUrl(kTxtLinkedInUrl),
            ),
          ],
        ),
      ],
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
