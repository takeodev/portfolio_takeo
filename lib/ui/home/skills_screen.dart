import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/widgets/section_title.dart';
import 'package:portfolio_takeo/widgets/skill_card.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    // The first item of each group is the core technology (highlighted).
    final groups = <(FaIconData, String, String, List<String>)>[
      (
        FontAwesomeIcons.mobileScreenButton,
        aL.skill_mobile,
        aL.skill_mobile_sub,
        ['Flutter', 'Dart', 'Android', 'Kotlin', 'Provider', 'Responsive design', 'Accessibility'],
      ),
      (
        FontAwesomeIcons.server,
        aL.skill_backend,
        aL.skill_backend_sub,
        ['Laravel', 'PHP', 'REST APIs', 'MariaDB / MySQL', 'SQL Server', 'Oracle', 'PostgreSQL', 'Delphi'],
      ),
      (
        FontAwesomeIcons.creditCard,
        aL.skill_payments,
        aL.skill_payments_sub,
        ['PagSeguro Smart POS', 'NFC-e / NF-e', 'SEFAZ', 'Billing', 'Self-checkout'],
      ),
      (FontAwesomeIcons.terminal, aL.skill_infra, aL.skill_infra_sub, ['Linux', 'Nginx', 'Git', 'CI / deploy scripts', 'Postman']),
    ];
    final gap = context.mix(1.8);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(label: aL.skills, title: aL.skills_title),
        LayoutBuilder(
          builder: (context, c) {
            final cols = c.maxWidth >= 900 ? 2 : 1;
            final w = (c.maxWidth - gap * (cols - 1)) / cols;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              crossAxisAlignment: WrapCrossAlignment.start,
              children: [
                for (final g in groups)
                  SizedBox(
                    width: w,
                    child: SkillCard(icon: g.$1, title: g.$2, subtitle: g.$3, items: g.$4),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
