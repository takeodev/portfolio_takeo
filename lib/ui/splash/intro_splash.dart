import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/ui/splash/logo_contours.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Opening animation (same idea as the Bridge Fiscal splash): the logotype is drawn stroke by stroke, fills in with a glow,
/// the tagline rises, then everything fades out. Plays once per app run, a tap or key skips it, and it is
/// never shown when the system asks to reduce motion. The page is already built underneath, so nothing waits on it.
class IntroSplash extends StatefulWidget {
  const IntroSplash({super.key, required this.child});
  final Widget child;

  static bool _played = false;

  @override
  State<IntroSplash> createState() => _IntroSplashState();
}

class _IntroSplashState extends State<IntroSplash> with SingleTickerProviderStateMixin {
  static const _total = Duration(milliseconds: 2800);
  late final AnimationController _c = AnimationController(vsync: this, duration: _total);
  bool _show = !IntroSplash._played;

  @override
  void initState() {
    super.initState();
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) setState(() => _show = false);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_show && !_c.isAnimating && _c.value == 0) {
      if (MediaQuery.of(context).disableAnimations) {
        _show = false;
      } else {
        IntroSplash._played = true;
        _c.forward();
      }
    }
  }

  void _skip() {
    if (_c.value < 0.8) _c.value = 0.8;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The page stays at the same position of the tree whether or not the overlay is up, so it is never rebuilt from scratch.
    final aL = AppLocalizations.of(context)!;
    final logoW = math.min(MediaQuery.sizeOf(context).width * 0.62, 440.0);
    final logoH = logoW * kLogoHeight / kLogoWidth;

    return Stack(
      children: [
        widget.child,
        if (_show)
          Positioned.fill(
            child: ExcludeSemantics(
              child: Focus(
                autofocus: true,
                onKeyEvent: (_, e) {
                  if (e is KeyDownEvent) _skip();
                  return KeyEventResult.ignored;
                },
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _skip,
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (context, _) {
                      final t = _c.value;
                      final out = _seg(t, 0.8, 1.0);
                      final fill = Curves.easeOut.transform(_seg(t, 0.40, 0.62));
                      final rise = Curves.easeOutCubic.transform(_seg(t, 0.55, 0.72));
                      return Opacity(
                        opacity: 1 - out,
                        child: Container(
                          color: AppColors.bg,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: logoW,
                                height: logoH,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    CustomPaint(
                                      painter: _LogoPainter(draw: t / 0.52, fill: fill),
                                    ),
                                    Opacity(
                                      opacity: fill,
                                      child: Image.asset('assets/images/logo.webp', fit: BoxFit.contain),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: context.mix(2.5)),
                              Opacity(
                                opacity: rise,
                                child: Transform.translate(
                                  offset: Offset(0, 14 * (1 - rise)),
                                  child: Text(aL.profession, style: context.text.body, textAlign: TextAlign.center),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  static double _seg(double t, double a, double b) => ((t - a) / (b - a)).clamp(0.0, 1.0);
}

/// Draws the logotype outlines progressively (each contour starts a bit after the previous one).
class _LogoPainter extends CustomPainter {
  _LogoPainter({required this.draw, required this.fill});

  /// 0..1 progress of the whole drawing phase (it may exceed 1 once finished).
  final double draw;

  /// 0..1 progress of the fill; the outline fades as the fill appears.
  final double fill;

  static final List<ui.Path> _paths = [
    for (final c in kLogoContours) ui.Path()..addPolygon([for (var i = 0; i < c.length; i += 2) Offset(c[i], c[i + 1])], true),
  ];
  static final List<double> _lengths = [for (final p in _paths) p.computeMetrics().fold(0.0, (a, m) => a + m.length)];

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / kLogoWidth;
    canvas.scale(scale);
    final shader = AppGradients.brand.createShader(const Rect.fromLTWH(0, 0, kLogoWidth, kLogoHeight));
    final alpha = 1 - 0.85 * fill;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..shader = shader
      ..color = Colors.white.withValues(alpha: alpha);
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeJoin = StrokeJoin.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7)
      ..shader = shader
      ..color = Colors.white.withValues(alpha: 0.55 * alpha);

    final n = _paths.length;
    for (var i = 0; i < n; i++) {
      final start = i * 0.045;
      final p = Curves.easeInOut.transform(((draw - start) / 0.42).clamp(0.0, 1.0));
      if (p <= 0) continue;
      final path = p >= 1 ? _paths[i] : _extract(_paths[i], _lengths[i] * p);
      canvas.drawPath(path, glow);
      canvas.drawPath(path, stroke);
    }
  }

  static ui.Path _extract(ui.Path src, double length) {
    final out = ui.Path();
    var left = length;
    for (final m in src.computeMetrics()) {
      if (left <= 0) break;
      out.addPath(m.extractPath(0, math.min(left, m.length)), Offset.zero);
      left -= m.length;
    }
    return out;
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.draw != draw || old.fill != fill;
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
