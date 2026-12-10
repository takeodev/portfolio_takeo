import 'package:flutter/material.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class NaviDrawerButton extends StatelessWidget {
  const NaviDrawerButton({super.key, required this.text, required this.section});
  final String text;
  final int section;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SectionController>();
    final selected = controller.currentSection == section;

    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      selected: selected,
      selectedTileColor: AppColors.surfaceHigh,
      title: Text(text, style: selected ? context.text.navActive : context.text.nav.copyWith(color: AppColors.textPrimary)),
      trailing: Icon(Icons.chevron_right_rounded, color: selected ? AppColors.accent : AppColors.textMuted, size: context.icon(4.5)),
      onTap: () {
        Scaffold.of(context).closeDrawer();
        controller.goTo(section);
      },
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
