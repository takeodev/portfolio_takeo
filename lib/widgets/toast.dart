import 'package:flutter/material.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

OverlayEntry? _current;

/// Short confirmation bubble at the bottom of the screen (e.g. "Copied"). One at a time: a new one replaces the old.
void showToast(BuildContext context, String message, {Duration stay = const Duration(milliseconds: 1800)}) {
  _current?.remove();
  final entry = OverlayEntry(builder: (_) => _Toast(message: message, stay: stay));
  _current = entry;
  Overlay.of(context).insert(entry);
  Future<void>.delayed(stay + const Duration(milliseconds: 400), () {
    if (_current == entry) _current = null;
    if (entry.mounted) entry.remove();
  });
}

class _Toast extends StatefulWidget {
  const _Toast({required this.message, required this.stay});
  final String message;
  final Duration stay;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _visible = true);
    });
    Future<void>.delayed(widget.stay, () {
      if (mounted) setState(() => _visible = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: context.mix(6),
      child: IgnorePointer(
        child: Center(
          child: AnimatedOpacity(
            opacity: _visible ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: Semantics(
              liveRegion: true,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: context.mix(2.4), vertical: context.mix(1.2)),
                decoration: BoxDecoration(
                  color: AppColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: AppColors.borderStrong),
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: Text(widget.message, style: context.text.bodyStrong),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
