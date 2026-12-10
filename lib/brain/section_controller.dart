import 'dart:math' as math;

import 'package:flutter/material.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class SectionController extends ChangeNotifier {
  final ScrollController scroll = ScrollController();
  int currentSection = 0;
  List<double> offsets = [];

  /// Set by the page: measures the real section positions right now (layout can change with fonts, images and window size).
  List<double> Function()? measure;

  void goTo(int section) {
    final fresh = measure?.call();
    if (fresh != null && fresh.isNotEmpty) offsets = fresh;
    if (section >= offsets.length) return;
    final target = math.min(offsets[section], scroll.position.maxScrollExtent);
    scroll.animateTo(target, duration: const Duration(milliseconds: 500), curve: Curves.easeOutCubic);
  }

  void setCurrent(int index) {
    if (index == currentSection) return;
    currentSection = index;
    notifyListeners();
  }

  void setOffsets(List<double> list) {
    offsets = list;
    notifyListeners();
  }

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
