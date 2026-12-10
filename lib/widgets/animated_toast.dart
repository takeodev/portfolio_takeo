import 'package:flutter/material.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

enum ToastPosition { top, center, bottom }

class AnimatedToast {
  static final List<_ToastRequest> _queue = [];
  static bool _isShowing = false;

  static Future<void> show(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 2),
    ToastPosition position = ToastPosition.bottom,
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    double fontSize = 16,
    double borderRadius = 12,
    EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  }) async {
    _queue.add(
      _ToastRequest(
        message: message,
        duration: duration,
        position: position,
        backgroundColor: backgroundColor,
        textColor: textColor,
        fontSize: fontSize,
        borderRadius: borderRadius,
        padding: padding,
      ),
    );

    if (!_isShowing) {
      _isShowing = true;
      await _processQueue(context);
      _isShowing = false;
    }
  }

  static Future<void> _processQueue(BuildContext context) async {
    while (_queue.isNotEmpty) {
      final request = _queue.removeAt(0);
      await _showSingleToast(context, request);
    }
  }

  static Future<void> _showSingleToast(BuildContext context, _ToastRequest request) async {
    final overlay = Overlay.of(context);

    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) {
        return ToastWidget(
          message: request.message,
          duration: request.duration,
          position: request.position,
          backgroundColor: request.backgroundColor,
          textColor: request.textColor,
          fontSize: request.fontSize,
          borderRadius: request.borderRadius,
          padding: request.padding,
          onFinish: () {
            entry.remove();
          },
        );
      },
    );

    overlay.insert(entry);

    await Future.delayed(request.duration + const Duration(milliseconds: 300));
  }
}

class _ToastRequest {
  final String message;
  final Duration duration;
  final ToastPosition position;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final double borderRadius;
  final EdgeInsets padding;

  _ToastRequest({
    required this.message,
    required this.duration,
    required this.position,
    required this.backgroundColor,
    required this.textColor,
    required this.fontSize,
    required this.borderRadius,
    required this.padding,
  });
}

class ToastWidget extends StatefulWidget {
  const ToastWidget({
    super.key,
    required this.message,
    required this.duration,
    required this.position,
    required this.backgroundColor,
    required this.textColor,
    required this.fontSize,
    required this.borderRadius,
    required this.padding,
    required this.onFinish,
  });
  final String message;
  final Duration duration;
  final ToastPosition position;

  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final double borderRadius;
  final EdgeInsets padding;

  final VoidCallback onFinish;

  @override
  State<ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<ToastWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offset;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));

    _offset = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _opacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();

    Future.delayed(widget.duration, () async {
      await _controller.reverse();
      widget.onFinish();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double getPosition(BuildContext context) {
    switch (widget.position) {
      case ToastPosition.top:
        return 80;
      case ToastPosition.center:
        return MediaQuery.of(context).size.height / 2 - 80;
      case ToastPosition.bottom:
        return MediaQuery.of(context).padding.bottom + 80;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottom = widget.position == ToastPosition.bottom;

    return Positioned(
      top: widget.position == ToastPosition.top ? getPosition(context) : null,
      bottom: bottom ? getPosition(context) : null,
      left: 20,
      right: 20,
      child: SlideTransition(
        position: _offset,
        child: FadeTransition(
          opacity: _opacity,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: widget.padding,
              decoration: BoxDecoration(color: widget.backgroundColor, borderRadius: BorderRadius.circular(widget.borderRadius)),
              child: Text(
                widget.message,
                style: TextStyle(color: widget.textColor, fontSize: widget.fontSize),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
