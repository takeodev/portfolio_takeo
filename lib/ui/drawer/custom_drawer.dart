import 'package:flutter/material.dart';
import 'package:portfolio_takeo/widgets/app_button.dart';
import 'package:portfolio_takeo/ui/palette/command_palette.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/ui/drawer/personal_info.dart';
import 'package:portfolio_takeo/ui/navi_bar/navi_bar.dart';
import 'package:portfolio_takeo/widgets/profile_image.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;

    return Drawer(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.mix(1.5)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const ProfileImage(size: 15),
                SizedBox(height: context.mix(1.5)),
                Text(kTxtName, style: context.text.h3, textAlign: TextAlign.center),
                SizedBox(height: context.mix(0.6)),
                Text(aL.profession, textAlign: TextAlign.center, style: context.text.small),
                SizedBox(height: context.mix(2)),
                AppButton(
                  primary: false,
                  dense: true,
                  text: aL.palette_button.replaceAll(' (Ctrl+K)', ''),
                  icon: Icon(Icons.search_rounded, color: AppColors.textSecondary, size: context.icon(4.5)),
                  onTap: () {
                    final nav = Navigator.of(context);
                    nav.pop(); // closes the drawer first
                    CommandPalette.open(nav.context);
                  },
                ),
                SizedBox(height: context.mix(1)),
                const NaviBar(drawer: true),
                const Divider(),
                SizedBox(height: context.mix(1)),
                const PersonalInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
