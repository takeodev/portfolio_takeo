import 'package:flutter/widgets.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Light/dark mode. Starts from the visitor's system setting and lives only for the visit: nothing is stored in the browser (LGPD).
class ThemeController extends ChangeNotifier {
  /// [light] forces the starting mode (tests); by default it follows the system.
  ThemeController({bool? light}) {
    AppColors.light = light ?? WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.light;
  }

  bool get light => AppColors.light;

  void toggle() {
    AppColors.light = !AppColors.light;
    notifyListeners();
    // Colors are read from AppColors in build(), so every widget (const ones included) must rebuild.
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
