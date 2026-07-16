import 'package:flutter/material.dart';

/// Reusable card widget used across the app.
/// Supports various styles via parameters while preserving existing UI.
class CommonCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Color? color;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;
  final Color? splashColor;
  final Color? highlightColor;
  final bool useInkWell;

  const CommonCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 28,
    this.color,
    this.border,
    this.boxShadow,
    this.onTap,
    this.splashColor,
    this.highlightColor,
    this.useInkWell = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveColor = color ?? theme.cardColor;
    final effectivePadding = padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 16);
    final decoration = BoxDecoration(
      color: effectiveColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: border,
      boxShadow: boxShadow,
    );

    final content = Padding(
      padding: effectivePadding,
      child: child,
    );

    if (onTap == null) {
      return Container(
        margin: margin,
        decoration: decoration,
        child: content,
      );
    }

    if (useInkWell) {
      return Container(
        margin: margin,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(borderRadius),
            // splashColor: splashColor ?? Colors.transparent,
            // highlightColor: highlightColor ?? Colors.transparent,
            splashColor: Colors.blue.withOpacity(0.2),
            highlightColor: Colors.blue.withOpacity(0.1),
            child: Ink(
              decoration: decoration,
              child: Container(
                width: double.infinity,
                decoration: decoration,
                child: content,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      margin: margin,
      child: Material(
        color: Colors.transparent,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            decoration: decoration,
            child: content,
          ),
        ),
      ),
    );
  }
}
