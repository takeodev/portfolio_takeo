import 'package:flutter/material.dart';
import 'package:portfolio_takeo/widgets/brand_icon.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/widgets/social_button.dart';
import 'package:portfolio_takeo/widgets/spaced_text.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SpacedText(title: 'E-mail 1', text: kTxtEmail1),
        const SpacedText(title: 'E-mail 2', text: kTxtEmail2),
        SocialButton(
          icon: Brand.whatsapp,
          url: whatsAppUri(context),
          semanticLabel: 'WhatsApp',
          label: aL.phone,
          urlText: kTxtContact,
        ),
        SocialButton(
          icon: Brand.linkedin,
          url: kTxtLinkedInUrl,
          semanticLabel: 'LinkedIn',
          label: 'LinkedIn',
          urlText: '@$kTxtLinkedIn',
        ),
        SocialButton(
          icon: Brand.github,
          url: 'https://github.com/$kTxtGitHub',
          semanticLabel: 'GitHub',
          label: 'GitHub',
          urlText: '@$kTxtGitHub',
        ),
      ],
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
