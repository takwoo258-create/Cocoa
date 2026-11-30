import 'package:flutter/material.dart';

/// v2.1.0 暖纸手账色系：纸张、墨水、和纸胶带与可可。
/// 保留 1.x 全部颜色命名以兼容既有页面，取值整体换成纸感。
class AppColors {
  // 纸与墨
  static const Color paper = Color(0xFFF5EDDC);
  static const Color paperDeep = Color(0xFFECE0C8);
  static const Color paperWhite = Color(0xFFFDFAF2);
  static const Color ink = Color(0xFF2F241A);
  static const Color inkSoft = Color(0xFF7C6A58);
  static const Color inkFaint = Color(0xFFB4A48E);

  // 可可族（沿用）
  static const Color cocoa = Color(0xFF6F4E37);
  static const Color mocha = Color(0xFF8B5E3C);
  static const Color latte = Color(0xFFC9A27E);
  static const Color rose = Color(0xFFC4756B);

  // 兼容旧名
  static const Color cream = paper;
  static const Color sand = Color(0xFFE3D5BC);
  static const Color white = paperWhite;

  // 语义色
  static const Color success = Color(0xFF6F9E6F);
  static const Color warn = Color(0xFFC9843C);
  static const Color danger = Color(0xFFB3543F);

  // 气泡（纸 slip / 牛皮纸）
  static const Color bubbleAgent = paperWhite;
  static const Color bubbleUser = Color(0xFFE8D3B8);
  static const Color bubbleSubjective = Color(0xFFF3E0D0);
  static const Color bubbleNotice = Color(0xFFEBE0CB);
  static const Color canvasBg = Color(0xFF2A1E18);

  // 和纸胶带
  static const Color tapeRose = Color(0xFFE8B4A0);
  static const Color tapeSage = Color(0xFFA8B894);
  static const Color tapeLatte = Color(0xFFD9BC94);
  static const Color tapeSky = Color(0xFFA9BCC4);
}

/// 兼容旧引用：改为极轻的纸面压暗，不再使用饱和渐变。
const LinearGradient kCocoaGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: <Color>[Color(0xFF7A5740), Color(0xFF6F4E37)],
);

const LinearGradient kRoseGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: <Color>[Color(0xFFDCA290), Color(0xFFC4756B)],
);

/// 衬线标题（Android 落到 Noto Serif CJK）。正文仍用用户选择的字体。
const String kSerifFamily = 'serif';

TextStyle serifStyle({
  double size = 16,
  FontWeight weight = FontWeight.w600,
  Color color = AppColors.ink,
  double height = 1.35,
  double letterSpacing = 0.2,
}) =>
    TextStyle(
      fontFamily: kSerifFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );

ThemeData buildAppTheme({String? fontFamily, String motion = 'normal'}) {
  const ColorScheme scheme = ColorScheme.light(
    primary: AppColors.cocoa,
    onPrimary: AppColors.paperWhite,
    primaryContainer: AppColors.paperDeep,
    onPrimaryContainer: AppColors.ink,
    secondary: AppColors.rose,
    onSecondary: AppColors.paperWhite,
    secondaryContainer: Color(0xFFF3E0D0),
    onSecondaryContainer: AppColors.ink,
    surface: AppColors.paper,
    onSurface: AppColors.ink,
    error: AppColors.danger,
    onError: AppColors.paperWhite,
  );

  final TextTheme base = ThemeData.light().textTheme.apply(
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
        fontFamily: fontFamily,
      );
  // 标题层统一衬线，正文层保留用户字体
  final TextTheme text = base.copyWith(
    displayLarge: base.displayLarge?.copyWith(fontFamily: kSerifFamily),
    displayMedium: base.displayMedium?.copyWith(fontFamily: kSerifFamily),
    displaySmall: base.displaySmall?.copyWith(fontFamily: kSerifFamily),
    headlineLarge: base.headlineLarge?.copyWith(fontFamily: kSerifFamily),
    headlineMedium: base.headlineMedium?.copyWith(fontFamily: kSerifFamily),
    headlineSmall: base.headlineSmall?.copyWith(fontFamily: kSerifFamily),
    titleLarge: base.titleLarge?.copyWith(fontFamily: kSerifFamily, fontWeight: FontWeight.w600),
    titleMedium: base.titleMedium?.copyWith(fontFamily: kSerifFamily, fontWeight: FontWeight.w600),
    titleSmall: base.titleSmall?.copyWith(fontFamily: kSerifFamily, fontWeight: FontWeight.w600),
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: fontFamily,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.paper,
    dividerColor: AppColors.sand,
    visualDensity: VisualDensity.standard,
    textTheme: text,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.paper,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: serifStyle(size: 18, weight: FontWeight.w700),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AppColors.ink,
      contentTextStyle: TextStyle(color: AppColors.paperWhite),
      behavior: SnackBarBehavior.floating,
    ),
    pageTransitionsTheme: PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: motion == 'off'
            ? const _NoTransitionsBuilder()
            : (motion == 'reduced'
                ? const _FadeTransitionsBuilder()
                : CocoaPageTransitionsBuilder()),
        TargetPlatform.iOS: motion == 'off'
            ? const _NoTransitionsBuilder()
            : (motion == 'reduced'
                ? const _FadeTransitionsBuilder()
                : CocoaPageTransitionsBuilder()),
        TargetPlatform.macOS: motion == 'off'
            ? const _NoTransitionsBuilder()
            : (motion == 'reduced'
                ? const _FadeTransitionsBuilder()
                : CocoaPageTransitionsBuilder()),
      },
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.paperWhite,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.sand),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.sand),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.cocoa, width: 1.4),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.cocoa,
        foregroundColor: AppColors.paperWhite,
        minimumSize: const Size(0, 48),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.cocoa,
        side: const BorderSide(color: AppColors.latte),
        minimumSize: const Size(0, 46),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.cocoa),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.paperWhite,
      indicatorColor: AppColors.paperDeep,
      elevation: 0,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, fontFamily: kSerifFamily),
      ),
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: AppColors.cocoa,
      unselectedLabelColor: AppColors.inkSoft,
      indicatorColor: AppColors.cocoa,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: TextStyle(fontFamily: kSerifFamily, fontSize: 13.5, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(fontFamily: kSerifFamily, fontSize: 13.5),
      dividerColor: Colors.transparent,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.paper,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.paper,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((Set<WidgetState> s) {
        return AppColors.paperWhite;
      }),
      trackColor: WidgetStateProperty.resolveWith((Set<WidgetState> s) {
        if (s.contains(WidgetState.selected)) return AppColors.cocoa;
        return AppColors.sand;
      }),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.cocoa,
      linearTrackColor: AppColors.sand,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.paperDeep,
      labelStyle: const TextStyle(fontSize: 11.5, color: AppColors.ink),
      side: const BorderSide(color: AppColors.sand),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
  );
}

/// v2.1.0 墨晕转场：淡入 + 轻微上浮与缩放，像纸页落定。
class CocoaPageTransitionsBuilder extends PageTransitionsBuilder {
  const CocoaPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final Animation<double> curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final Animation<double> out = CurvedAnimation(
      parent: secondaryAnimation,
      curve: Curves.easeIn,
    );
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.018),
          end: Offset.zero,
        ).animate(curved),
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.985, end: 1).animate(curved),
          child: FadeTransition(
            opacity: Tween<double>(begin: 1, end: 0.35).animate(out),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _NoTransitionsBuilder extends PageTransitionsBuilder {
  const _NoTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) =>
      child;
}

class _FadeTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final Animation<double> curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );
    return FadeTransition(opacity: curved, child: child);
  }
}