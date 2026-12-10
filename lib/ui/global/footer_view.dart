import 'package:flutter/material.dart';
import 'package:portfolio_takeo/widgets/brand_icon.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/ui/navi_bar/navi_bar.dart';
import 'package:portfolio_takeo/widgets/privacy_link.dart';
import 'package:portfolio_takeo/widgets/social_button.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class FooterView extends StatelessWidget {
  const FooterView({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: context.mix(3), horizontal: context.mix(3)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const NaviBar(),
          SizedBox(height: context.mix(2)),
          Text(kTxtName, style: context.text.h3, textAlign: TextAlign.center),
          SizedBox(height: context.mix(0.5)),
          Text(aL.profession, style: context.text.small, textAlign: TextAlign.center),
          SizedBox(height: context.mix(2)),
          Wrap(
            spacing: context.mix(1.5),
            runSpacing: context.mix(1),
            alignment: WrapAlignment.center,
            children: [
              SocialButton(icon: Brand.whatsapp, url: whatsAppUri(context), semanticLabel: 'WhatsApp'),
              SocialButton(icon: Brand.linkedin, url: kTxtLinkedInUrl, semanticLabel: 'LinkedIn'),
              SocialButton(icon: Brand.github, url: 'https://github.com/$kTxtGitHub', semanticLabel: 'GitHub'),
            ],
          ),
          SizedBox(height: context.mix(2)),
          const PrivacyLink(),
          Text('© ${DateTime.now().year} $kTxtName', style: context.text.small),
        ],
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
