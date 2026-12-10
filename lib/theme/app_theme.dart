import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Single source of truth for colors, gradients, shapes, shadows and text styles.
/// Screens and widgets never hardcode these: change them here and the whole site follows.
abstract final class AppColors {
  /// Current mode, switched by `ThemeController` (the widgets read the getters below every build).
  static bool light = false;

  static Color _p(Color dark, Color lightColor) => light ? lightColor : dark;

  static Color get bg => _p(const Color(0xFF050816), const Color(0xFFF4F6FB));
  static Color get surface => _p(const Color(0xFF0D1226), const Color(0xFFFFFFFF));
  static Color get surfaceHigh => _p(const Color(0xFF151B36), const Color(0xFFECEFF7));
  static Color get border => _p(const Color(0x1FFFFFFF), const Color(0x240B1030)); // 12% / 14%
  static Color get borderStrong => _p(const Color(0x4DFFFFFF), const Color(0x4D0B1030)); // 30%

  static Color get textPrimary => _p(Colors.white, const Color(0xFF0B1020));
  static Color get textSecondary => _p(const Color(0xFFB8BECF), const Color(0xFF3B4560));
  static Color get textMuted => _p(const Color(0xFF8B93A7), const Color(0xFF5A647D));

  static Color get primary => _p(const Color(0xFF6A53F5), const Color(0xFF5B3DF5));
  static Color get primaryDeep => const Color(0xFF4316DB);
  static Color get accent => _p(const Color(0xFF00C9FF), const Color(0xFF00729C)); // light: AA contrast as text (5.0:1 on the page)
  static Color get link => _p(const Color(0xFF5B9DFF), const Color(0xFF1B5FD1));

  static Color get success => _p(const Color(0xFF3DDC84), const Color(0xFF0F7A43));
  static Color get error => _p(const Color(0xFFFF6B6B), const Color(0xFFC62F2F));
  static Color get warning => _p(const Color(0xFFFFB74D), const Color(0xFFA35800));
  static const whatsapp = Color(0xFF25D366);
}

abstract final class AppGradients {
  /// Brand gradient (text highlights, frames, accents).
  static LinearGradient get brand => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: AppColors.light
        ? const [Color(0xFF4316DB), Color(0xFF5B3DF5), Color(0xFF0A86C9)]
        : const [Color(0xFF4316DB), Color(0xFF6A53F5), Color(0xFF00C9FF), Color(0xFFA1C4FD)],
  );

  /// Same look as [brand] but with the contrast text needs (WCAG AA, 4.5:1): the dark-purple start is lighter on dark, the cyan end
  /// deeper on light. Use it for gradient text; [brand] stays for frames, glows and the logotype.
  static LinearGradient get text => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: AppColors.light
        ? const [Color(0xFF4316DB), Color(0xFF5B3DF5), Color(0xFF0872AB)]
        : const [Color(0xFF8472FF), Color(0xFF00C9FF), Color(0xFFA1C4FD)],
  );

  /// Primary button fill (white text on it, in both modes).
  static const button = LinearGradient(colors: [Color(0xFF5B3DF5), Color(0xFF1AA7F5)]);
}

abstract final class AppRadius {
  static const sm = 10.0;
  static const md = 14.0;
  static const lg = 20.0;
  static const pill = 999.0;
}

abstract final class AppShadows {
  /// Soft colored glow under an element; [strength] 0..1.
  static List<BoxShadow> glow(Color color, {double strength = 0.35}) => [
    BoxShadow(
      color: color.withValues(alpha: strength),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> get card => [
    BoxShadow(color: AppColors.light ? const Color(0x1A0B1030) : const Color(0x66000000), blurRadius: 24, offset: const Offset(0, 10)),
  ];
}

/// Responsive text styles. Use `context.text.body` etc.
class AppText {
  const AppText(this.context);
  final BuildContext context;

  TextStyle _s(double size, FontWeight w, {Color? color, double? height, double? spacing}) => TextStyle(
    fontFamily: AppTheme.fontFamily,
    // Floor keeps text readable on small phones; on larger screens context.font() is already above it.
    fontSize: math.max(context.font(size), size * 6.4),
    fontWeight: w,
    color: color ?? AppColors.textPrimary,
    height: height,
    letterSpacing: spacing,
    decoration: TextDecoration.none,
  );

  TextStyle get display => _s(4.8, FontWeight.w900, height: 1.15);
  TextStyle get displayAccent => _s(4, FontWeight.w900, height: 1.2);
  TextStyle get h1 => _s(4.2, FontWeight.w900, height: 1.2);
  TextStyle get h2 => _s(3.2, FontWeight.w800, height: 1.25);
  TextStyle get h3 => _s(2.8, FontWeight.w700);
  TextStyle get lead => _s(2.8, FontWeight.w400, color: AppColors.textSecondary, height: 1.6);
  TextStyle get body => _s(2.5, FontWeight.w400, color: AppColors.textSecondary, height: 1.6);
  TextStyle get bodyStrong => _s(2.5, FontWeight.w500, height: 1.5);
  TextStyle get small => _s(2.2, FontWeight.w400, color: AppColors.textMuted, height: 1.4);
  TextStyle get chip => _s(2.1, FontWeight.w500, color: AppColors.textSecondary);
  TextStyle get button => _s(2.4, FontWeight.w700, spacing: 0.3);
  TextStyle get overline => _s(2.1, FontWeight.w800, spacing: 3);
  TextStyle get nav => _s(2.6, FontWeight.w500, color: AppColors.textMuted);
  TextStyle get navActive => _s(2.6, FontWeight.w800);
  TextStyle get link => _s(2.4, FontWeight.w700, color: AppColors.link);
}

extension AppThemeContext on BuildContext {
  AppText get text => AppText(this);
}

abstract final class AppTheme {
  static const fontFamily = 'Geist';

  /// Theme for the mode currently set in [AppColors.light].
  static ThemeData current() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: AppColors.light ? Brightness.light : Brightness.dark,
    ).copyWith(surface: AppColors.surface, primary: AppColors.primary, secondary: AppColors.accent);
    return ThemeData(
      useMaterial3: true,
      brightness: AppColors.light ? Brightness.light : Brightness.dark,
      fontFamily: fontFamily,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      canvasColor: AppColors.bg,
      drawerTheme: DrawerThemeData(backgroundColor: AppColors.bg),
      dividerTheme: DividerThemeData(color: AppColors.border),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: AppColors.surfaceHigh, borderRadius: BorderRadius.circular(AppRadius.sm)),
        textStyle: TextStyle(color: AppColors.textPrimary, fontFamily: fontFamily),
      ),
      scrollbarTheme: ScrollbarThemeData(thumbColor: WidgetStateProperty.all(AppColors.borderStrong)),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
