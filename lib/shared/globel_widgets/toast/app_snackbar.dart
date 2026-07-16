import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

class AppSnackBar {
  static void show({
    required BuildContext context,
    required String message,
    Color backgroundColor = const Color(0xFF1F2937),
    IconData icon = Icons.info_outline,
    Duration duration = const Duration(seconds: 4),
    VoidCallback? onCancel,
  }) {
    final messenger = ScaffoldMessenger.of(context);

    messenger.clearSnackBars();

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor,
        elevation: 8,
        duration: duration,
        showCloseIcon: true,
        closeIconColor: Colors.white,
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        content: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        action: SnackBarAction(
          label: 'Cancel',
          textColor: AppColors.white,
          onPressed: () {
            messenger.hideCurrentSnackBar();
            onCancel?.call();
          },
        ),
      ),
    );
  }

  static void success({
    required BuildContext context,
    required String message,
    VoidCallback? onCancel,
  }) {
    show(
      context: context,
      message: message,
      backgroundColor: const Color(0xFF16A34A),
      icon: Icons.check_circle_outline,
      onCancel: onCancel,
    );
  }

  static void error({
    required BuildContext context,
    required String message,
    VoidCallback? onCancel,
  }) {
    show(
      context: context,
      message: message,
      backgroundColor: const Color(0xFFDC2626),
      icon: Icons.error_outline,
      onCancel: onCancel,
    );
  }

  static void warning({
    required BuildContext context,
    required String message,
    VoidCallback? onCancel,
  }) {
    show(
      context: context,
      message: message,
      backgroundColor: const Color(0xFFD97706),
      icon: Icons.warning_amber_rounded,
      onCancel: onCancel,
    );
  }
}