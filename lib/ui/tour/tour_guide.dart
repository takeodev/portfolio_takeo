import 'dart:math' as math;
import 'dart:ui' as ui show SemanticsRole;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_takeo/brain/section_controller.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_takeo/brain/tour.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/app_button.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Guided tour (same idea as the Bridge Fiscal panel tour): a spotlight moves over the parts of the page and a small card
/// explains each one. Buttons or arrow keys move, Esc closes. Nothing is stored: the visitor starts it when they want.
class TourGuide {
  static OverlayEntry? _entry;

  static bool get running => _entry != null;

  static void start(BuildContext context) {
    if (_entry != null) return;
    final overlay = Overlay.of(context, rootOverlay: true);
    final returnFocus = FocusManager.instance.primaryFocus;
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _TourLayer(
        onEnd: () {
          entry.remove();
          entry.dispose();
          _entry = null;
          returnFocus?.requestFocus();
        },
      ),
    );
    _entry = entry;
    overlay.insert(entry);
  }
}

const _sectionOf = {TourId.resume: 0, TourId.skills: 1, TourId.projects: 2, TourId.experience: 3, TourId.contact: 4};

class _Step {
  const _Step(this.id, this.icon, this.title, this.text);
  final TourId? id; // null = the welcome card, centered
  final IconData icon;
  final String title;
  final String text;
}

class _TourLayer extends StatefulWidget {
  const _TourLayer({required this.onEnd});
  final VoidCallback onEnd;

  @override
  State<_TourLayer> createState() => _TourLayerState();
}

class _TourLayerState extends State<_TourLayer> with SingleTickerProviderStateMixin {
  late final AnimationController _move = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));
  final FocusNode _focus = FocusNode(debugLabel: 'tour');
  List<_Step> _steps = const [];
  int _index = 0;
  int _token = 0;
  Rect? _from;
  Rect? _to;

  /// Closes the tour and takes the visitor back to the top of the page.
  void _finish() {
    final nav = context.read<SectionController>();
    widget.onEnd();
    nav.goTo(0);
  }

  bool get _reduced => MediaQuery.of(context).disableAnimations;

  Rect? get _hole {
    final t = _to;
    if (t == null) return null;
    final f = _from ?? t;
    return Rect.lerp(f, t, Curves.easeOutCubic.transform(_move.value));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_steps.isEmpty) {
      _steps = _buildSteps(AppLocalizations.of(context)!);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus(); // the arrow keys and Esc work right away
        _go(0);
      });
    } else {
      // Window resized: measure the current target again, without scrolling.
      WidgetsBinding.instance.addPostFrameCallback((_) => _remeasure());
    }
  }

  /// The menu key sits on the section links (wide) or on the menu button (phone); a missing target just centers the card.
  List<_Step> _buildSteps(AppLocalizations aL) {
    final all = [
      _Step(null, Icons.waving_hand_rounded, aL.tour_welcome_title, aL.tour_welcome_text),
      _Step(TourId.menu, Icons.near_me_rounded, aL.tour_menu_title, aL.tour_menu_text),
      _Step(TourId.language, Icons.translate_rounded, aL.tour_language_title, aL.tour_language_text),
      _Step(TourId.theme, Icons.contrast_rounded, aL.tour_theme_title, aL.tour_theme_text),
      _Step(TourId.resume, Icons.description_rounded, aL.tour_resume_title, aL.tour_resume_text),
      _Step(TourId.skills, Icons.layers_rounded, aL.tour_skills_title, aL.tour_skills_text),
      _Step(TourId.projects, Icons.rocket_launch_rounded, aL.tour_projects_title, aL.tour_projects_text),
      _Step(TourId.experience, Icons.timeline_rounded, aL.tour_experience_title, aL.tour_experience_text),
      _Step(TourId.contact, Icons.mail_rounded, aL.tour_contact_title, aL.tour_contact_text),
      _Step(TourId.whatsapp, Icons.chat_rounded, aL.tour_whatsapp_title, aL.tour_whatsapp_text),
    ];
    return all;
  }

  Rect? _rectOf(BuildContext ctx) {
    final box = ctx.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _go(int i) async {
    if (!mounted || i < 0 || i >= _steps.length) return;
    final token = ++_token;
    final step = _steps[i];
    setState(() => _index = i);
    Rect? target;
    var ctx = step.id == null ? null : tourKeys[step.id]!.currentContext;
    final section = _sectionOf[step.id];
    if (ctx == null && section != null) {
      // The part is far from the viewport and not built yet: scroll to its section first.
      context.read<SectionController>().goTo(section);
      await Future<void>.delayed(const Duration(milliseconds: 650));
      if (!mounted || token != _token) return;
      ctx = tourKeys[step.id]!.currentContext;
    }
    if (ctx != null && ctx.mounted) {
      // Brings the part into view (it is a no-op for the fixed top bar and the WhatsApp button).
      // ignore: use_build_context_synchronously
      await Scrollable.ensureVisible(
        ctx,
        alignment: 0.22,
        duration: _reduced ? Duration.zero : const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted || token != _token) return;
      target = ctx.mounted ? _rectOf(ctx) : null;
    }
    if (!mounted || token != _token) return;
    setState(() {
      _from = _hole ?? target;
      _to = target;
    });
    _reduced ? _move.value = 1 : _move.forward(from: 0);
  }

  void _remeasure() {
    if (!mounted || _steps.isEmpty) return;
    final id = _steps[_index].id;
    final ctx = id == null ? null : tourKeys[id]!.currentContext;
    if (ctx == null || !ctx.mounted) return;
    setState(() {
      _to = _rectOf(ctx);
      _from = _to;
      _move.value = 1;
    });
  }

  @override
  void dispose() {
    _move.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_steps.isEmpty) return const SizedBox.shrink();
    final aL = AppLocalizations.of(context)!;
    final step = _steps[_index];
    final last = _index == _steps.length - 1;

    return BlockSemantics(
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.escape): _finish,
          const SingleActivator(LogicalKeyboardKey.arrowRight): () => last ? _finish() : _go(_index + 1),
          const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _go(_index - 1),
        },
        child: FocusScope(
          child: Focus(
            focusNode: _focus,
            child: Stack(
              children: [
                // The scrim swallows every click and scroll: the page stays still while the tour runs.
                Positioned.fill(child: ModalBarrier(dismissible: false, color: Colors.transparent)),
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _move,
                      builder: (_, _) => CustomPaint(painter: _SpotlightPainter(_hole)),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: CustomSingleChildLayout(
                    delegate: _CardLayout(_to, sideFirst: _sectionOf.containsKey(step.id) && step.id != TourId.resume),
                    child: Semantics(
                      container: true,
                      explicitChildNodes: true,
                      scopesRoute: true,
                      namesRoute: true,
                      role: ui.SemanticsRole.dialog,
                      label: step.title,
                      child: _Card(
                        step: step,
                        count: '${_index + 1} ${aL.tour_of} ${_steps.length}',
                        first: _index == 0,
                        last: last,
                        onNext: last ? _finish : () => _go(_index + 1),
                        onPrev: () => _go(_index - 1),
                        onSkip: _finish,
                        labels: (aL.tour_skip, aL.tour_prev, last ? aL.tour_done : aL.tour_next),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Dark veil with a rounded hole over the target and a gradient outline around it.
class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter(this.hole);
  final Rect? hole;

  @override
  void paint(Canvas canvas, Size size) {
    final veil = Path()..addRect(Offset.zero & size);
    RRect? rr;
    if (hole != null) {
      rr = RRect.fromRectAndRadius(hole!.inflate(6), const Radius.circular(AppRadius.md));
      veil.addRRect(rr);
      veil.fillType = PathFillType.evenOdd;
    }
    canvas.drawPath(veil, Paint()..color = const Color(0xC7030510));
    if (rr != null) {
      canvas.drawRRect(
        rr,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..shader = AppGradients.brand.createShader(rr.outerRect),
      );
    }
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) => old.hole != hole;
}

/// Puts the card below the target, else above, else beside it; centered when there is no target.
class _CardLayout extends SingleChildLayoutDelegate {
  _CardLayout(this.target, {this.sideFirst = false});
  final Rect? target;

  /// Section titles sit above their content: the card goes beside them when there is room, so it hides nothing.
  final bool sideFirst;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints c) =>
      BoxConstraints(maxWidth: math.min(380, c.maxWidth - 24), maxHeight: c.maxHeight - 24);

  @override
  Offset getPositionForChild(Size size, Size child) {
    double clampX(double x) => x.clamp(12.0, math.max(12.0, size.width - child.width - 12));
    double clampY(double y) => y.clamp(12.0, math.max(12.0, size.height - child.height - 12));
    final t = target?.inflate(6);
    if (t == null) return Offset(clampX((size.width - child.width) / 2), clampY((size.height - child.height) / 2));
    const gap = 16.0;
    if (sideFirst && t.right + gap + child.width <= size.width - 12) {
      return Offset(t.right + gap, clampY(t.center.dy - child.height / 2));
    }
    final x = clampX(t.center.dx - child.width / 2);
    if (t.bottom + gap + child.height <= size.height - 12) return Offset(x, t.bottom + gap);
    if (t.top - gap - child.height >= 12) return Offset(x, t.top - gap - child.height);
    if (t.right + gap + child.width <= size.width - 12) return Offset(t.right + gap, clampY(t.center.dy - child.height / 2));
    return Offset(clampX(t.left - gap - child.width), clampY(t.center.dy - child.height / 2));
  }

  @override
  bool shouldRelayout(_CardLayout old) => old.target != target || old.sideFirst != sideFirst;
}

class _Card extends StatelessWidget {
  const _Card({
    required this.step,
    required this.count,
    required this.first,
    required this.last,
    required this.onNext,
    required this.onPrev,
    required this.onSkip,
    required this.labels,
  });
  final _Step step;
  final String count;
  final bool first;
  final bool last;
  final VoidCallback onNext;
  final VoidCallback onPrev;
  final VoidCallback onSkip;
  final (String, String, String) labels; // skip, previous, next/done

  @override
  Widget build(BuildContext context) {
    final (skip, prev, next) = labels;
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(context.mix(2)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.borderStrong),
          boxShadow: AppShadows.card,
        ),
        child: FocusTraversalGroup(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(gradient: AppGradients.button, borderRadius: BorderRadius.circular(AppRadius.sm)),
                    child: Icon(step.icon, color: Colors.white, size: context.icon(4.5)),
                  ),
                  SizedBox(width: context.mix(1.2)),
                  Expanded(child: Text(step.title, style: context.text.h3)),
                ],
              ),
              SizedBox(height: context.mix(1.2)),
              Text(step.text, style: context.text.body.copyWith(color: AppColors.textSecondary)),
              SizedBox(height: context.mix(1.8)),
              Row(
                children: [
                  Expanded(child: Text(count, style: context.text.small)),
                  if (!last) TextButton(onPressed: onSkip, child: Text(skip)),
                ],
              ),
              SizedBox(height: context.mix(0.6)),
              Wrap(
                spacing: context.mix(1),
                runSpacing: context.mix(1),
                children: [
                  if (!first) AppButton(primary: false, dense: true, text: prev, onTap: onPrev),
                  AppButton(dense: true, text: next, onTap: onNext),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
