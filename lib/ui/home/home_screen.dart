import 'dart:ui' show SemanticsRole;
import 'package:flutter/rendering.dart' show RenderAbstractViewport, ScrollCacheExtent;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard, KeyDownEvent, KeyEvent, LogicalKeyboardKey;
import 'package:portfolio_takeo/ui/palette/command_palette.dart';
import 'package:portfolio_takeo/ui/tour/tour_guide.dart';
import 'package:portfolio_takeo/brain/tour.dart';
import 'package:portfolio_takeo/widgets/brand_icon.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/ui/drawer/custom_drawer.dart';
import 'package:portfolio_takeo/ui/global/footer_view.dart';
import 'package:portfolio_takeo/ui/global/global_scaffold.dart';
import 'package:portfolio_takeo/ui/home/contact_screen.dart';
import 'package:portfolio_takeo/ui/home/experience_screen.dart';
import 'package:portfolio_takeo/ui/home/introduction_screen.dart';
import 'package:portfolio_takeo/ui/home/projects_screen.dart';
import 'package:portfolio_takeo/ui/home/skills_screen.dart';
import 'package:portfolio_takeo/widgets/fade_slide_in.dart';
import 'package:portfolio_takeo/widgets/page_padding.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Widget> _sectionList = [IntroductionScreen(), SkillsScreen(), ProjectsScreen(), ExperienceScreen(), ContactScreen()];
  late final ScrollController _scroll;
  final List<GlobalKey> _keys = [GlobalKey(), GlobalKey(), GlobalKey(), GlobalKey(), GlobalKey()];

  @override
  void initState() {
    super.initState();
    final controller = context.read<SectionController>();
    controller.measure = _measureOffsets;
    _scroll = controller.scroll..addListener(_detectCurrentSection);
    WidgetsBinding.instance.addPostFrameCallback((_) => _captureOffsets());
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  /// Ctrl+K / Cmd+K opens the command palette from anywhere on the page, with or without a focused widget.
  bool _onKey(KeyEvent e) {
    final kb = HardwareKeyboard.instance;
    if (e is! KeyDownEvent || e.logicalKey != LogicalKeyboardKey.keyK || !(kb.isControlPressed || kb.isMetaPressed)) return false;
    if (TourGuide.running) return false;
    CommandPalette.open(context);
    return true;
  }

  /// Scroll offset that puts the top of each section at the top of the viewport (independent of the current scroll position).
  List<double> _measureOffsets() {
    final list = <double>[];
    for (final key in _keys) {
      final box = key.currentContext?.findRenderObject();
      final viewport = box == null ? null : RenderAbstractViewport.maybeOf(box);
      list.add(box is RenderBox && box.attached && viewport != null ? viewport.getOffsetToReveal(box, 0).offset : 0);
    }
    return list;
  }

  void _captureOffsets() => context.read<SectionController>().setOffsets(_measureOffsets());

  /// The current section is the last one whose top is above 35% of the viewport; at the very end it is the last one.
  void _detectCurrentSection() {
    final controller = context.read<SectionController>();
    final pos = controller.scroll.position;
    final offsets = _measureOffsets();
    var section = 0;
    for (var i = 0; i < offsets.length; i++) {
      if (offsets[i] <= pos.pixels + pos.viewportDimension * 0.35) section = i;
    }
    if (pos.pixels >= pos.maxScrollExtent - 4) section = offsets.length - 1;
    controller.setCurrent(section);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    _scroll.removeListener(_detectCurrentSection);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<SectionController>();

    return Scaffold(
      drawer: CustomDrawer(),
      floatingActionButton: SizedBox(
        key: tourKeys[TourId.whatsapp],
        width: 60,
        height: 60,
        child: FloatingActionButton(
          tooltip: AppLocalizations.of(context)!.whatsapp_fab,
          backgroundColor: AppColors.whatsapp,
          shape: const CircleBorder(),
          onPressed: () => openUrl(whatsAppUri(context)),
          child: BrandIcon(Brand.whatsapp, color: Colors.white, size: 32),
        ),
      ),
      body: GlobalScaffold(
        child: SelectionArea(
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            child: ListView.builder(
              controller: nav.scroll,
              // Few light sections: build them all so their positions are always measurable.
              scrollCacheExtent: const ScrollCacheExtent.pixels(20000),
              itemCount: _sectionList.length + 1,
              itemBuilder: (_, index) {
                if (index >= _sectionList.length) {
                  return Semantics(container: true, explicitChildNodes: true, role: SemanticsRole.contentInfo, child: const FooterView());
                }
                final aL = AppLocalizations.of(context)!;
                final names = [aL.home, aL.skills, aL.projects, aL.experience, aL.contacts];
                return Container(
                  key: _keys[index],
                  child: PagePadding(
                    isFirst: index == 0,
                    child: Semantics(
                      container: true,
                      explicitChildNodes: true,
                      role: SemanticsRole.region,
                      label: names[index],
                      child: FadeSlideIn(scroll: nav.scroll, child: _sectionList[index]),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
