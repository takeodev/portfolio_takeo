import 'package:flutter/material.dart';
import 'package:portfolio_takeo/brain/tour.dart';
import 'package:portfolio_takeo/widgets/brand_icon.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/app_button.dart';
import 'package:portfolio_takeo/widgets/contact_form.dart';
import 'package:portfolio_takeo/widgets/section_title.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Build with --dart-define=CONTACT_FORM=false to hide the form (e.g. while the server mail settings are not in place).
const bool kContactForm = bool.fromEnvironment('CONTACT_FORM', defaultValue: true);

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final iconSize = context.icon(4.5);

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(aL.contact_text, style: context.text.lead),
        SizedBox(height: context.mix(2.5)),
        Text(aL.or_direct, style: context.text.small),
        SizedBox(height: context.mix(1.2)),
        Wrap(
          spacing: context.mix(1.5),
          runSpacing: context.mix(1.5),
          children: [
            AppButton(
              text: 'WhatsApp',
              icon: BrandIcon(Brand.whatsapp, color: Colors.white, size: iconSize),
              onTap: () => openUrl(whatsAppUri(context)),
            ),
            AppButton(
              primary: false,
              text: 'E-mail',
              icon: Icon(Icons.mail_outline_rounded, color: AppColors.textSecondary, size: iconSize),
              onTap: () => openUrl('mailto:$kTxtEmail2'),
            ),
            AppButton(
              primary: false,
              text: 'LinkedIn',
              icon: BrandIcon(Brand.linkedin, color: AppColors.textSecondary, size: iconSize),
              onTap: () => openUrl(kTxtLinkedInUrl),
            ),
            AppButton(
              primary: false,
              text: 'GitHub',
              icon: BrandIcon(Brand.github, color: AppColors.textSecondary, size: iconSize),
              onTap: () => openUrl('https://github.com/$kTxtGitHub'),
            ),
          ],
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(key: tourKeys[TourId.contact], label: aL.contacts, title: aL.contact_title),
        LayoutBuilder(
          builder: (context, c) {
            if (!kContactForm) return intro;
            if (c.maxWidth < 900) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  intro,
                  SizedBox(height: context.mix(3)),
                  const ContactForm(),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: intro),
                SizedBox(width: context.mix(4)),
                const Expanded(child: ContactForm()),
              ],
            );
          },
        ),
      ],
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
