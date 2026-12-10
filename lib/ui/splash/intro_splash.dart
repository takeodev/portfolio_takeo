import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_takeo/brain/boot_clock.dart';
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
  // Timeline in ms on the page clock. The outlines are drawn by web/index.html as soon as the page opens (same contours, same
  // timing, see tool/gen_boot_logo.py) and this widget continues from there. The fill, the tagline and the fade-out start
  // once the fill image is decoded (never before 1.2 s), so nothing is repeated, cut, or shown half-ready.
  static const _drawStep = 70.2; // delay between contours
  static const _drawSpan = 655.2; // time one contour takes to be drawn
  static const _fillAt = 1200.0; // earliest start of the fill
  static const _logoAsset = AssetImage('assets/images/logo.webp');

  late final Ticker _ticker = createTicker(_tick);
  final ValueNotifier<double> _w = ValueNotifier(0); // page clock, ms
  bool _show = !IntroSplash._played;
  double _boot = 0; // ms already elapsed on the page when Flutter started
  double? _readyAt; // page clock when the fill image became ready
  double? _fillStart; // page clock when the fill begins (null: waiting for the image)

  void _tick(Duration elapsed) {
    final w = _boot + elapsed.inMicroseconds / 1000;
    _w.value = w;
    final ready = _readyAt;
    if (ready != null) _fillStart ??= math.max(_fillAt, ready);
    final f = _fillStart;
    if (f != null && w >= f + 1800) {
      _ticker.stop();
      if (mounted) setState(() => _show = false);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_show && !_ticker.isActive && _w.value == 0) {
      if (MediaQuery.of(context).disableAnimations) {
        _show = false;
      } else {
        IntroSplash._played = true;
        _boot = bootElapsedMs();
        _w.value = _boot;
        _ticker.start();
        void ready() => _readyAt ??= _w.value;
        precacheImage(_logoAsset, context).then((_) => ready(), onError: (_) => ready());
      }
    }
  }

  void _skip() {
    final w = _w.value;
    _readyAt ??= w;
    _fillStart = math.min(_fillStart ?? double.infinity, w - 1200); // jump straight to the fade-out
  }

  @override
  void dispose() {
    _ticker.dispose();
    _w.dispose();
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
                  child: ValueListenableBuilder<double>(
                    valueListenable: _w,
                    builder: (context, w, _) {
                      final f = _fillStart; // null while the fill image is still loading: the outline stays complete
                      final out = f == null ? 0.0 : _seg(w, f + 1200, f + 1800);
                      final fill = f == null ? 0.0 : Curves.easeOut.transform(_seg(w, f, f + 660));
                      final rise = f == null ? 0.0 : Curves.easeOutCubic.transform(_seg(w, f + 450, f + 960));
                      return Opacity(
                        opacity: 1 - out,
                        child: Container(
                          color: AppColors.bg,
                          alignment: Alignment.center,
                          child: Stack(
                            children: [
                              // The logotype stays exactly at the center (web/index.html draws it there); the tagline goes below it.
                              Center(
                                child: SizedBox(
                                  width: logoW,
                                  height: logoH,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      CustomPaint(painter: _LogoPainter(drawMs: w, fill: fill)),
                                      Opacity(
                                        opacity: fill,
                                        child: Image.asset('assets/images/logo.webp', fit: BoxFit.contain),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0,
                                right: 0,
                                top: MediaQuery.sizeOf(context).height / 2 + logoH / 2 + context.mix(2.5),
                                child: Opacity(
                                  opacity: rise,
                                  child: Transform.translate(
                                    offset: Offset(0, 14 * (1 - rise)),
                                    child: Text(aL.profession, style: context.text.body, textAlign: TextAlign.center),
                                  ),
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
  _LogoPainter({required this.drawMs, required this.fill});

  /// Page clock in ms (the contours start one after the other, see [_IntroSplashState]).
  final double drawMs;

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
      final p = Curves.easeInOut.transform(((drawMs - i * _IntroSplashState._drawStep) / _IntroSplashState._drawSpan).clamp(0.0, 1.0));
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
  bool shouldRepaint(_LogoPainter old) => old.drawMs != drawMs || old.fill != fill;
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
