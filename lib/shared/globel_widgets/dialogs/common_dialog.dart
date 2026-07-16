import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

/// Type of status dialog (success or error).
enum StatusDialogType { success, error }

/// Reusable dialog for success/error feedback.
/// Use [showCommonDialog] to display it with blur overlay.
class CommonDialog extends StatelessWidget {
  final StatusDialogType type;
  final String iconAsset;
  final double? assetWidth;
  final double? assetHeight;
  final String title;
  final double? titleFontSize;
  final String? message;
  final String primaryButtonText;
  final VoidCallback onPrimaryPressed;

  /// Optional secondary button (e.g. "Cancel").
  final String? secondaryButtonText;
  final VoidCallback? onSecondaryPressed;

  /// When set, overrides [ThemeData.scaffoldBackgroundColor] for the card surface.
  final Color? backgroundColor;

  const CommonDialog({
    super.key,
    required this.type,
    required this.iconAsset,
    this.assetWidth,
    this.assetHeight,
    required this.title,
    this.titleFontSize,
    this.message,
    required this.primaryButtonText,
    required this.onPrimaryPressed,
    this.secondaryButtonText,
    this.onSecondaryPressed,
    this.backgroundColor,
  });

  Color get _accentColor {
    switch (type) {
      case StatusDialogType.success:
        return AppColors.primary;
      case StatusDialogType.error:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: assetWidth ?? 96,
              height: assetHeight ?? 96,
              child: SvgPicture.asset(
                iconAsset,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: titleFontSize ?? 18,
                fontWeight: FontWeight.w600,
                color: AppColors.activeText,
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  color: theme.textTheme.bodySmall?.color,
                  height: 1.4,
                ),
              ),
            ],
            const SizedBox(height: 24),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: onPrimaryPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accentColor,
                      shape: const StadiumBorder(),
                      elevation: 0,
                    ),
                    child: Text(
                      primaryButtonText,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                if (secondaryButtonText != null) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: onSecondaryPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _accentColor,
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      child: Text(
                        secondaryButtonText!,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Shows any dialog content with shared blur overlay and transition.
  /// Use for custom dialogs (e.g. PaymentModeConfirmationDialog).
  static Future<T?> showAppDialog<T>({
    required BuildContext context,
    required Widget child,
    String barrierLabel = 'app-dialog',
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: false,
      barrierLabel: barrierLabel,
      barrierColor: Colors.transparent,
      pageBuilder: (ctx, _, _) {
        return Stack(
          children: [
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(color: AppColors.scrim),
              ),
            ),
            Center(child: child),
          ],
        );
      },
      transitionBuilder: (ctx, anim, _, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.98, end: 1).animate(curved),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 180),
    );
  }
}

/// Shows the common dialog with blurred background.
/// Use for success/error feedback across the app.
Future<void> showCommonDialog({
  required BuildContext context,
  required StatusDialogType type,
  required String iconAsset,
  double? assetWidth,
  double? assetHeight,
  required String title,
  double? titleFontSize,
  String? message,
  required String primaryButtonText,
  required VoidCallback onPrimaryPressed,
  String? secondaryButtonText,
  VoidCallback? onSecondaryPressed,
  Color? dialogBackgroundColor,
}) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: 'CommonDialog',
    barrierColor: Colors.black26,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, _, _) {
      return SafeArea(
        child: Center(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: CommonDialog(
              type: type,
              iconAsset: iconAsset,
              assetWidth: assetWidth,
              assetHeight: assetHeight,
              title: title,
              titleFontSize: titleFontSize,
              message: message,
              primaryButtonText: primaryButtonText,
              onPrimaryPressed: onPrimaryPressed,
              secondaryButtonText: secondaryButtonText,
              onSecondaryPressed: onSecondaryPressed,
              backgroundColor: dialogBackgroundColor,
            ),
          ),
        ),
      );
    },
    transitionBuilder: (_, animation, _, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOut);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.95, end: 1).animate(curved),
          child: child,
        ),
      );
    },
  );
}
