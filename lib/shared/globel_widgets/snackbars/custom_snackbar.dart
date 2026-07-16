import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

/// Visual variant for [CustomSnackBar].
enum CustomSnackBarType {
  /// Pale mint surface, green border (success-style).
  success,

  /// White surface, red border (error-style).
  error,
}

/// Card-style snackbar content.
///
/// Layout (vertical [Column]):
/// 1. **Title row** — [icon] and [title] in a [Row].
/// 2. **Title content** — optional [message] below the row, starting under the icon (same left edge).
///
/// Use [showCustomSnackBar] to show from the top of the screen, or embed this widget yourself
/// (e.g. in a [Stack]).
class CustomSnackBar extends StatelessWidget {
  const CustomSnackBar({
    super.key,
    required this.type,
    required this.icon,
    required this.title,
    /// Body copy under the title row ("contents of" the title).
    this.message,
    this.iconSize = 24,
    this.gapBetweenIconAndTitle = 12,
  });

  final CustomSnackBarType type;
  final Widget icon;
  final String title;
  final String? message;
  final double iconSize;
  final double gapBetweenIconAndTitle;

  static const double _borderRadius = 14;
  static const EdgeInsets _padding = EdgeInsets.all(18);
  static const Color _successBackground = Color(0xFFF5FFF5);
  static const Color _successBorder = Color(0xFF4CAF50);

  Color get _backgroundColor {
    switch (type) {
      case CustomSnackBarType.success:
        return _successBackground;
      case CustomSnackBarType.error:
        return Colors.white;
    }
  }

  Color get _borderColor {
    switch (type) {
      case CustomSnackBarType.success:
        return _successBorder;
      case CustomSnackBarType.error:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.activeText,
          fontWeight: FontWeight.w700,
          fontSize: 16,
        );
    final bodyStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColors.deactiveText,
          fontWeight: FontWeight.w400,
          fontSize: 14,
          height: 1.35,
        );

    final section2 = (message == null || message!.isEmpty)
        ? null
        : Text(message!, style: bodyStyle);

    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: _backgroundColor,
          borderRadius: BorderRadius.circular(_borderRadius),
          border: Border.all(color: _borderColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: _padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: Center(child: icon),
                ),
                SizedBox(width: gapBetweenIconAndTitle),
                Expanded(child: Text(title, style: titleStyle)),
              ],
            ),
            if (section2 != null) ...[
              const SizedBox(height: 10),
              section2,
            ],
          ],
        ),
      ),
    );
  }
}

OverlayEntry? _activeCustomSnackBarEntry;

/// Shows [CustomSnackBar] from the **top** of the screen (overlay), narrower than full width,
/// with a short slide-in / slide-out animation.
void showCustomSnackBar({
  required BuildContext context,
  required CustomSnackBarType type,
  required Widget icon,
  required String title,
  /// Shown in section 2 under the title row (see [CustomSnackBar]).
  String? message,
  Duration duration = const Duration(seconds: 4),
  /// Upper bound for snackbar width; on narrow screens it shrinks to fit [horizontalInset].
  double maxWidth = 280,
  double horizontalInset = 20,
  double topInset = 8,
}) {
  showTopOverlayBanner(
    context: context,
    autoDismissDuration: duration,
    maxWidth: maxWidth,
    horizontalInset: horizontalInset,
    topInset: topInset,
    child: CustomSnackBar(
      type: type,
      icon: icon,
      title: title,
      message: message,
    ),
  );
}

/// Shows arbitrary [child] in the same top overlay slot as [showCustomSnackBar].
///
/// [autoDismissDuration] — `null` keeps the banner until [onReady]'s `dismiss` runs
/// or the overlay is replaced.
void showTopOverlayBanner({
  required BuildContext context,
  required Widget child,
  Duration? autoDismissDuration = const Duration(seconds: 4),
  double maxWidth = 280,
  double horizontalInset = 20,
  double topInset = 8,
  /// Called after the first frame with a function that animates out then disposes the entry.
  void Function(VoidCallback dismiss)? onReady,
}) {
  _activeCustomSnackBarEntry?.remove();
  _activeCustomSnackBarEntry = null;

  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) {
    return;
  }

  final theme = Theme.of(context);
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => Theme(
      data: theme,
      child: _TopCustomSnackBarHost(
        maxWidth: maxWidth,
        horizontalInset: horizontalInset,
        topInset: topInset,
        autoDismissDuration: autoDismissDuration,
        onReady: onReady,
        onRemoved: () {
          entry.remove();
          if (_activeCustomSnackBarEntry == entry) {
            _activeCustomSnackBarEntry = null;
          }
        },
        child: child,
      ),
    ),
  );
  _activeCustomSnackBarEntry = entry;
  overlay.insert(entry);
}

class _TopCustomSnackBarHost extends StatefulWidget {
  const _TopCustomSnackBarHost({
    required this.child,
    required this.onRemoved,
    this.autoDismissDuration,
    this.onReady,
    required this.maxWidth,
    required this.horizontalInset,
    required this.topInset,
  });

  final Widget child;
  final VoidCallback onRemoved;
  final Duration? autoDismissDuration;
  final void Function(VoidCallback dismiss)? onReady;
  final double maxWidth;
  final double horizontalInset;
  final double topInset;

  static const Duration _animDuration = Duration(milliseconds: 220);

  @override
  State<_TopCustomSnackBarHost> createState() => _TopCustomSnackBarHostState();
}

class _TopCustomSnackBarHostState extends State<_TopCustomSnackBarHost> {
  bool _visible = false;
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _visible = true);
      widget.onReady?.call(_dismiss);
    });
    final auto = widget.autoDismissDuration;
    if (auto != null) {
      _dismissTimer = Timer(auto, _dismiss);
    }
  }

  void _dismiss() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    if (!mounted) return;
    setState(() => _visible = false);
    Future<void>.delayed(_TopCustomSnackBarHost._animDuration, () {
      if (mounted) widget.onRemoved();
    });
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final screenW = MediaQuery.sizeOf(context).width;
    final available = screenW - (widget.horizontalInset * 2);
    final cappedMax = math.max(0.0, math.min(widget.maxWidth, available));

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: padding.top + widget.topInset,
          left: widget.horizontalInset,
          right: widget.horizontalInset,
          child: AnimatedSlide(
            duration: _TopCustomSnackBarHost._animDuration,
            curve: Curves.easeOutCubic,
            offset: _visible ? Offset.zero : const Offset(0, -1.15),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: cappedMax),
                child: widget.child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}