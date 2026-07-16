import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Breakpoint-based utilities (use with LayoutBuilder constraints)
// ---------------------------------------------------------------------------

/// Responsive layout utilities using LayoutBuilder constraints only.
/// Use with LayoutBuilder: ResponsiveUtils.horizontalPadding(constraints)
abstract final class ResponsiveUtils {
  /// Breakpoint for compact phones (e.g. iPhone SE).
  static const double compactWidth = 360;

  /// Breakpoint for medium screens (large phones).
  static const double mediumWidth = 600;

  /// Returns horizontal padding for main content from [constraints].
  /// 16 on compact, 24 on medium, 32 on large (tablets).
  static double horizontalPadding(BoxConstraints constraints) {
    final width = constraints.maxWidth;
    if (width < compactWidth) return 16;
    if (width < mediumWidth) return 24;
    return 32;
  }

  /// Returns horizontal padding for header/back button row from [constraints].
  static double headerPadding(BoxConstraints constraints) {
    final width = constraints.maxWidth;
    return width < compactWidth ? 12 : 16;
  }
}

// ---------------------------------------------------------------------------
// Proportional scaling (use with Responsive widget)
// ---------------------------------------------------------------------------

/// Scale factors for proportional sizing. Use [w], [h], [sp] for layout values.
class AppResponsive {
  /// Width scale factor (maxWidth / baseWidth, clamped).
  final double responsiveWidth;

  /// Height scale factor (maxHeight / baseHeight, clamped).
  final double responsiveHeight;

  const AppResponsive(this.responsiveWidth, this.responsiveHeight);

  /// Reads the app-wide responsive scale from [AppResponsiveScope].
  /// Falls back to `1.0` scaling if no scope exists.
  static AppResponsive of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppResponsiveScope>();
    return scope?.responsive ?? const AppResponsive(1.0, 1.0);
  }

  /// Full-form alias for [responsiveWidth].
  double get scaleWidth => responsiveWidth;

  /// Full-form alias for [responsiveHeight].
  double get scaleHeight => responsiveHeight;

  /// Width-based scaling: `r.w(100)` scales 100 to current width.
  double w(double v) => v * responsiveWidth;

  /// Full-form alias for [w].
  double width(double v) => w(v);

  /// Height-based scaling: `r.h(100)` scales 100 to current height.
  double h(double v) => v * responsiveHeight;

  /// Full-form alias for [h].
  double height(double v) => h(v);

  /// Average scaling for radius, icons, overall size.
  double sp(double v) => v * ((responsiveWidth + responsiveHeight) / 2);

  /// Full-form alias for [sp].
  double scale(double v) => sp(v);
}

/// Provides an app-wide [AppResponsive] via an [InheritedWidget].
///
/// Place this once near the top of the widget tree (e.g. inside `MaterialApp.builder`)
/// so all screens can call `AppResponsive.of(context)` without re-creating scale logic.
class AppResponsiveScope extends InheritedWidget {
  final AppResponsive responsive;

  const AppResponsiveScope({
    super.key,
    required this.responsive,
    required super.child,
  });

  @override
  bool updateShouldNotify(AppResponsiveScope oldWidget) {
    return oldWidget.responsive.responsiveWidth != responsive.responsiveWidth ||
        oldWidget.responsive.responsiveHeight != responsive.responsiveHeight;
  }
}

/// Calculates [AppResponsive] from [MediaQuery] and provides it to descendants.
class AppResponsiveProvider extends StatelessWidget {
  final Widget child;
  final double baseWidth;
  final double baseHeight;
  final double minScale;
  final double maxScale;

  const AppResponsiveProvider({
    super.key,
    required this.child,
    this.baseWidth = 375,
    this.baseHeight = 812,
    this.minScale = 0.85,
    this.maxScale = 1.25,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final scaleWidth = (size.width / baseWidth).clamp(minScale, maxScale);
    final scaleHeight = (size.height / baseHeight).clamp(minScale, maxScale);
    return AppResponsiveScope(
      responsive: AppResponsive(scaleWidth, scaleHeight),
      child: child,
    );
  }
}

/// Wraps content with [LayoutBuilder] and provides [AppResponsive] for scaling.
/// Base dimensions default to 375×812 (iPhone-like).
class Responsive extends StatelessWidget {
  final double baseWidth;
  final double baseHeight;
  final Widget Function(BuildContext context, AppResponsive r) builder;

  const Responsive({
    super.key,
    required this.builder,
    this.baseWidth = 375,
    this.baseHeight = 812,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final scaleWidth = (c.maxWidth / baseWidth).clamp(0.7, 1.25);
        final scaleHeight = (c.maxHeight / baseHeight).clamp(0.7, 1.25);
        return builder(context, AppResponsive(scaleWidth, scaleHeight));
      },
    );
  }
}
