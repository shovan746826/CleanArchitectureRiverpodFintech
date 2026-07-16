import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

/// A reusable custom numeric keypad matching the provided rounded design.
///
/// This widget does **not** show the system keyboard. Instead it exposes
/// callbacks for digit taps, backspace and visibility toggle so that it can
/// be wired to an [OtpFieldController] or any other state management solution.
class CustomNumberPad extends StatelessWidget {
  final ValueChanged<int>? onDigitPressed;
  final VoidCallback? onBackspacePressed;
  final VoidCallback? onToggleVisibility;

  /// Whether the OTP is currently obscured.
  final bool isObscured;

  /// Spacing between keys vertically.
  final double verticalSpacing;

  /// Size of each circular key.
  final double keySize;

  const CustomNumberPad({
    super.key,
    this.onDigitPressed,
    this.onBackspacePressed,
    this.onToggleVisibility,
    this.isObscured = true,
    this.verticalSpacing = 12,
    this.keySize = 72,
  });

  /// Computes responsive key size from [constraints].
  /// Uses [keySize] as max, ensures min 40 for touch targets.
  /// Respects both width and height to prevent overflow on short screens.
  static double _effectiveKeySize(
    BoxConstraints constraints,
    double keySize,
    double verticalSpacing,
  ) {
    const horizontalPadding = 48.0;
    const minKeySize = 40.0;
    const gapBetweenKeys = 16.0;

    final availableWidth = constraints.maxWidth - horizontalPadding;
    final widthBasedSize = (availableWidth - gapBetweenKeys * 2) / 3;

    // 4 rows of keys + 3.5 vertical gaps
    final spacingRatio = verticalSpacing / keySize;
    final heightBasedSize = constraints.maxHeight.isFinite
        ? constraints.maxHeight / (4 + 3.5 * spacingRatio)
        : double.infinity;

    final sizeFromWidth = widthBasedSize.clamp(minKeySize, keySize);
    final sizeFromHeight = heightBasedSize.isFinite && heightBasedSize > 0
        ? heightBasedSize.clamp(minKeySize, keySize)
        : keySize;

    return (sizeFromWidth < sizeFromHeight ? sizeFromWidth : sizeFromHeight)
        .clamp(minKeySize, keySize);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return _NumberPadContent(
          constraints: constraints,
          keySize: keySize,
          verticalSpacing: verticalSpacing,
          effectiveKeySize: _effectiveKeySize(constraints, keySize, verticalSpacing),
          onDigitPressed: onDigitPressed,
          onBackspacePressed: onBackspacePressed,
          onToggleVisibility: onToggleVisibility,
          isObscured: isObscured,
        );
      },
    );
  }
}

class _NumberPadContent extends StatelessWidget {
  final BoxConstraints constraints;
  final double keySize;
  final double verticalSpacing;
  final double effectiveKeySize;
  final ValueChanged<int>? onDigitPressed;
  final VoidCallback? onBackspacePressed;
  final VoidCallback? onToggleVisibility;
  final bool isObscured;

  const _NumberPadContent({
    required this.constraints,
    required this.keySize,
    required this.verticalSpacing,
    required this.effectiveKeySize,
    this.onDigitPressed,
    this.onBackspacePressed,
    this.onToggleVisibility,
    this.isObscured = true,
  });

  void _handleDigitTap(BuildContext context, int digit) {
    HapticFeedback.lightImpact();
    onDigitPressed?.call(digit);
  }

  void _handleBackspaceTap() {
    HapticFeedback.selectionClick();
    onBackspacePressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveVerticalSpacing =
        verticalSpacing * (effectiveKeySize / keySize);

    Widget buildKey({
      required Widget child,
      VoidCallback? onTap,
    }) {
      return InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          width: effectiveKeySize,
          height: effectiveKeySize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.secondaryButton,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: child,
        ),
      );
    }

    final digitFontSize = (effectiveKeySize * 24 / keySize).clamp(18.0, 24.0);

    Widget buildDigit(int digit) {
      return buildKey(
        onTap: () => _handleDigitTap(context, digit),
        child: Text(
          '$digit',
          style: theme.textTheme.titleMedium?.copyWith(
                fontSize: digitFontSize,
                fontWeight: FontWeight.w500,
                color: theme.textTheme.titleMedium?.color,
              ) ??
              TextStyle(fontSize: digitFontSize),
        ),
      );
    }

    final iconColor = theme.iconTheme.color ?? Colors.black87;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildDigit(1),
            buildDigit(2),
            buildDigit(3),
          ],
        ),
        SizedBox(height: effectiveVerticalSpacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildDigit(4),
            buildDigit(5),
            buildDigit(6),
          ],
        ),
        SizedBox(height: effectiveVerticalSpacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildDigit(7),
            buildDigit(8),
            buildDigit(9),
          ],
        ),
        SizedBox(height: effectiveVerticalSpacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Empty placeholder to visually align the row.
            SizedBox(width: effectiveKeySize, height: effectiveKeySize),
            buildDigit(0),
            buildKey(
              onTap: onBackspacePressed == null ? null : _handleBackspaceTap,
              child: Icon(
                Icons.backspace_outlined,
                color: iconColor,
              ),
            ),
          ],
        ),
        SizedBox(height: effectiveVerticalSpacing / 2),
        if (onToggleVisibility != null)
          TextButton(
            onPressed: () {
              HapticFeedback.selectionClick();
              onToggleVisibility?.call();
            },
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              textStyle: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Text(isObscured ? 'Show' : 'Hide'),
          ),
      ],
    );
  }
}

