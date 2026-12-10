import 'package:flutter/material.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Fades and lifts its child once, the first time it scrolls into view. Skipped when the system asks to reduce motion.
class FadeSlideIn extends StatefulWidget {
  const FadeSlideIn({super.key, required this.scroll, required this.child});
  final ScrollController scroll;
  final Widget child;

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
  late final Animation<double> _v = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  bool _shown = false;

  @override
  void initState() {
    super.initState();
    widget.scroll.addListener(_scheduleCheck);
    _scheduleCheck();
  }

  bool _pending = false;

  /// Measures after the frame, when the layout already reflects the new scroll position.
  void _scheduleCheck() {
    if (_shown || _pending) return;
    _pending = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pending = false;
      _check();
    });
  }

  void _check() {
    if (_shown || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    if (box.localToGlobal(Offset.zero).dy < MediaQuery.sizeOf(context).height * 0.92) {
      _shown = true;
      MediaQuery.of(context).disableAnimations ? _c.value = 1 : _c.forward();
    }
  }

  @override
  void dispose() {
    widget.scroll.removeListener(_scheduleCheck);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _v,
      child: widget.child,
      // alwaysIncludeSemantics: Flutter hides zero-opacity widgets from screen readers, which would empty every section
      // that has not been scrolled to yet.
      builder: (context, child) => Opacity(
        opacity: _v.value,
        alwaysIncludeSemantics: true,
        child: Transform.translate(offset: Offset(0, 24 * (1 - _v.value)), child: child),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
