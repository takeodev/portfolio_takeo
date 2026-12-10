import 'dart:ui' as ui show SemanticsRole;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_takeo/brain/constants.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:portfolio_takeo/brain/theme_controller.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/ui/tour/tour_guide.dart';
import 'package:provider/provider.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Command palette (Ctrl+K / Cmd+K, or the search button): type to jump to a section or run an action. Nothing is stored.
class CommandPalette {
  static bool _open = false;

  static Future<void> open(BuildContext context) async {
    if (_open) return;
    _open = true;
    // The root navigator's context outlives whatever opened the palette (the drawer, for example).
    final host = Navigator.of(context, rootNavigator: true).context;
    final aL = AppLocalizations.of(host)!;
    final reduced = MediaQuery.of(host).disableAnimations;
    try {
      await showGeneralDialog<void>(
        context: host,
        barrierDismissible: true,
        barrierLabel: aL.palette_button,
        barrierColor: const Color(0xA6030510),
        transitionDuration: reduced ? Duration.zero : const Duration(milliseconds: 140),
        transitionBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
        pageBuilder: (_, _, _) => const _PaletteDialog(),
      );
    } finally {
      _open = false;
    }
  }
}

class _Command {
  const _Command(this.group, this.icon, this.title, this.keywords, this.run);
  final String group;
  final IconData icon;
  final String title;
  final String keywords;
  final void Function(BuildContext context) run;
}

/// Lowercase without accents, so "tecnologia" finds "Tecnologias" and "curriculo" finds "Currículo".
String _fold(String s) {
  const from = 'áàâãäéèêëíìîïóòôõöúùûüçñ';
  const to = 'aaaaaeeeeiiiiooooouuuucn';
  final b = StringBuffer();
  for (final c in s.toLowerCase().runes) {
    final ch = String.fromCharCode(c);
    final i = from.indexOf(ch);
    b.write(i >= 0 ? to[i] : ch);
  }
  return b.toString();
}

class _PaletteDialog extends StatefulWidget {
  const _PaletteDialog();

  @override
  State<_PaletteDialog> createState() => _PaletteDialogState();
}

class _PaletteDialogState extends State<_PaletteDialog> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();
  List<_Command> _all = const [];
  List<_Command> _shown = const [];
  int _sel = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _all = _commands(context);
    _filter(_input.text);
  }

  List<_Command> _commands(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final language = context.read<AppLocalizationsController>();
    final theme = context.read<ThemeController>();
    final pt = language.locale.languageCode == 'pt';

    _Command go(int section, IconData icon, String title, String kw) =>
        _Command(aL.palette_go, icon, title, kw, (c) => c.read<SectionController>().goTo(section));
    _Command link(IconData icon, String title, String kw, String Function(BuildContext) url) =>
        _Command(aL.palette_links, icon, title, kw, (c) => openUrl(url(c)));

    return [
      go(0, Icons.home_rounded, aL.home, 'home inicio topo top'),
      go(1, Icons.layers_rounded, aL.skills, 'skills tecnologias stack flutter dart laravel'),
      go(2, Icons.rocket_launch_rounded, aL.projects, 'projects projetos produtos poupa bridge'),
      go(3, Icons.timeline_rounded, aL.experience, 'experience experiencia carreira trabalho'),
      go(4, Icons.mail_rounded, aL.contacts, 'contact contato mensagem formulario form'),
      _Command(
        aL.palette_actions,
        theme.light ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
        theme.light ? aL.theme_to_dark : aL.theme_to_light,
        'theme tema dark light escuro claro noite dia',
        (c) => c.read<ThemeController>().toggle(),
      ),
      _Command(
        aL.palette_actions,
        Icons.translate_rounded,
        pt ? aL.language_en : aL.language_pt,
        'language idioma lingua english ingles portugues portuguese',
        (c) => c.read<AppLocalizationsController>().changeLocale(pt ? 'en-US' : 'pt-BR'),
      ),
      _Command(aL.palette_actions, Icons.explore_outlined, aL.tour_button, 'tour guia guide passeio', TourGuide.start),
      _Command(
        aL.palette_actions,
        Icons.download_rounded,
        aL.download_resume,
        'resume curriculo cv pdf download baixar',
        (_) => openUrl(pt ? kTxtBRResumeUrl : kTxtUSResumeUrl),
      ),
      link(Icons.chat_rounded, aL.whatsapp_fab, 'whatsapp zap telefone phone', whatsAppUri),
      link(Icons.mail_outline_rounded, aL.palette_email, 'email e-mail gmail', (_) => 'mailto:$kTxtEmail2'),
      link(Icons.work_outline_rounded, 'LinkedIn', 'linkedin perfil profile', (_) => kTxtLinkedInUrl),
      link(Icons.code_rounded, 'GitHub', 'github git perfil profile', (_) => 'https://github.com/$kTxtGitHub'),
      link(
        Icons.integration_instructions_outlined,
        aL.palette_source,
        'codigo source repository repositorio github portfolio',
        (_) => 'https://github.com/$kTxtGitHub/portfolio_takeo',
      ),
      link(
        Icons.privacy_tip_outlined,
        aL.privacy_policy,
        'privacy privacidade lgpd politica policy',
        (_) => 'https://www.takeodev.com/${pt ? 'privacidade' : 'privacy'}.html',
      ),
    ];
  }

  void _filter(String q) {
    final terms = _fold(q).split(' ').where((t) => t.isNotEmpty).toList();
    final starts = _fold(q).trim();
    var out = _all.where((c) {
      final hay = _fold('${c.title} ${c.keywords} ${c.group}');
      return terms.every(hay.contains);
    }).toList();
    // Titles that begin with what was typed come first; the rest keep their order.
    if (starts.isNotEmpty) {
      out = [...out.where((c) => _fold(c.title).startsWith(starts)), ...out.where((c) => !_fold(c.title).startsWith(starts))];
    }
    _shown = out;
    _sel = 0;
  }

  void _move(int d) {
    if (_shown.isEmpty) return;
    setState(() => _sel = (_sel + d) % _shown.length);
    if (_sel < 0) setState(() => _sel = _shown.length - 1);
    // Keeps the selected row in view (rows are a fixed height).
    final top = _sel * _rowHeight, bottom = top + _rowHeight;
    if (!_scroll.hasClients) return;
    if (top < _scroll.offset) {
      _scroll.jumpTo(top);
    } else if (bottom > _scroll.offset + _scroll.position.viewportDimension) {
      _scroll.jumpTo(bottom - _scroll.position.viewportDimension);
    }
  }

  static const _rowHeight = 52.0;

  void _runSelected() => _run(_sel);

  void _run(int i) {
    if (i < 0 || i >= _shown.length) return;
    final c = _shown[i];
    final nav = Navigator.of(context);
    final host = nav.context;
    nav.pop();
    // After the palette closes, so the scroll or the tour starts on a clean screen.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (host.mounted) c.run(host);
    });
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final listH = (size.height * 0.5).clamp(120.0, 7 * _rowHeight);

    return SafeArea(
      child: Align(
        alignment: const Alignment(0, -0.55),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Semantics(
              container: true,
              explicitChildNodes: true,
              scopesRoute: true,
              namesRoute: true,
              role: ui.SemanticsRole.dialog,
              label: aL.palette_button,
              child: CallbackShortcuts(
                bindings: {
                  const SingleActivator(LogicalKeyboardKey.escape): () => Navigator.of(context).pop(),
                  const SingleActivator(LogicalKeyboardKey.arrowDown): () => _move(1),
                  const SingleActivator(LogicalKeyboardKey.arrowUp): () => _move(-1),
                  const SingleActivator(LogicalKeyboardKey.enter): _runSelected,
                },
                child: Material(
                  color: AppColors.surface,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    side: BorderSide(color: AppColors.borderStrong),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                        child: Row(
                          children: [
                            Icon(Icons.search_rounded, color: AppColors.textMuted),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _input,
                                focusNode: _focus,
                                autofocus: true,
                                style: context.text.body,
                                cursorColor: AppColors.accent,
                                decoration: InputDecoration(
                                  hintText: aL.palette_hint,
                                  hintStyle: context.text.body.copyWith(color: AppColors.textMuted),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                onChanged: (v) => setState(() => _filter(v)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 1, color: AppColors.border),
                      if (_shown.isEmpty)
                        Semantics(
                          liveRegion: true,
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(aL.palette_empty, style: context.text.small),
                          ),
                        )
                      else
                        SizedBox(
                          height: (_shown.length * _rowHeight).clamp(0.0, listH),
                          child: ListView.builder(
                            controller: _scroll,
                            itemExtent: _rowHeight,
                            itemCount: _shown.length,
                            itemBuilder: (_, i) => _Row(command: _shown[i], selected: i == _sel, onTap: () => _run(i)),
                          ),
                        ),
                      Divider(height: 1, color: AppColors.border),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(aL.palette_keys, style: context.text.small),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.command, required this.selected, required this.onTap});
  final _Command command;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '${command.title}, ${command.group}',
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        child: Container(
          color: selected ? AppColors.accent.withValues(alpha: 0.14) : null,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(command.icon, size: 22, color: selected ? AppColors.accent : AppColors.textSecondary),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  command.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.body.copyWith(color: AppColors.textPrimary),
                ),
              ),
              const SizedBox(width: 12),
              Text(command.group, style: context.text.small),
              if (selected) ...[const SizedBox(width: 10), Icon(Icons.keyboard_return_rounded, size: 16, color: AppColors.textMuted)],
            ],
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
