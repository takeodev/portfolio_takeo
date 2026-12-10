import 'package:flutter/material.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:provider/provider.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Link to the static privacy policy page (Portuguese or English, following the site language).
class PrivacyLink extends StatelessWidget {
  const PrivacyLink({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final pt = context.watch<AppLocalizationsController>().locale.languageCode == 'pt';
    final url = 'https://www.takeodev.com/${pt ? 'privacidade' : 'privacy'}.html';
    return Semantics(
      link: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        onTap: () => openUrl(url),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Text(aL.privacy_policy, style: context.text.link.copyWith(decoration: TextDecoration.underline)),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
