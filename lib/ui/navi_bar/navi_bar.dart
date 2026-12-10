import 'package:flutter/material.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/ui/navi_bar/navi_button.dart';
import 'package:portfolio_takeo/ui/navi_bar/navi_drawer_button.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Section links as a column: [drawer] = list tiles for the side menu, otherwise plain nav buttons (footer).
class NaviBar extends StatelessWidget {
  const NaviBar({super.key, this.drawer = false});
  final bool drawer;

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final items = [(aL.home, 0), (aL.skills, 1), (aL.projects, 2), (aL.experience, 3), (aL.contacts, 4)];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (text, section) in items)
          drawer ? NaviDrawerButton(text: text, section: section) : NaviButton(text: text, section: section),
      ],
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
