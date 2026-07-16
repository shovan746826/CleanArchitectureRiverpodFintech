import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/data/models/agree_disagree_dialog_content.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/buttons/common_button.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/dialogs/common_dialog.dart';

/// Reusable agree/disagree dialog with configurable content and action labels.
/// Use [show] to display with custom content, or [PaymentModeConfirmationDialog]
/// for payment mode presets.
class AgreeDisagreeDialog extends StatelessWidget {
  final AgreeDisagreeDialogContent content;
  final String backLabel;
  final String agreeLabel;
  final VoidCallback? onBack;
  final VoidCallback? onAgree;

  const AgreeDisagreeDialog({
    super.key,
    required this.content,
    this.backLabel = 'Back',
    this.agreeLabel = 'Yes, I Agree',
    this.onBack,
    this.onAgree,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final availableWidth = MediaQuery.of(context).size.width - 48;
    final width = availableWidth * 0.94;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: width,
            child: Material(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with icon and title
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        content.leading,
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            content.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const _PerforatedDivider(),
                    const SizedBox(height: 16),

                    // Confirmation section
                    Text(
                      content.subtitle,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Bullet points
                    ...content.bullets.map(
                      (text) => _BulletItem(theme: theme, text: text),
                    ),

                    const SizedBox(height: 16),

                    // Note section
                    Text(
                      content.noteTitle,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 12),

                    ...content.notes.map(
                      (text) => _BulletItem(theme: theme, text: text),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Transform.translate(
            offset: const Offset(0, 20),
            child: SizedBox(
              width: width,
              child: _BottomActionBar(
                backLabel: backLabel,
                agreeLabel: agreeLabel,
                onBack: onBack ?? () => Navigator.of(context).pop(false),
                onAgree: onAgree ?? () => Navigator.of(context).pop(true),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Shows the dialog with blurred background.
  /// Returns true if user taps agree, false if back.
  static Future<bool?> show(
    BuildContext context, {
    required AgreeDisagreeDialogContent content,
    String backLabel = 'Back',
    String agreeLabel = 'Yes, I Agree',
    String barrierLabel = 'agree-disagree-dialog',
  }) {
    return CommonDialog.showAppDialog<bool>(
      context: context,
      barrierLabel: barrierLabel,
      child: AgreeDisagreeDialog(
        content: content,
        backLabel: backLabel,
        agreeLabel: agreeLabel,
      ),
    );
  }
}

class _BulletItem extends StatelessWidget {
  final ThemeData theme;
  final String text;

  const _BulletItem({required this.theme, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 7, right: 12),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurface,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.4,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Payment mode confirmation dialog shown when user selects Pay by Bank or Card
/// and taps Continue. Uses [AgreeDisagreeDialog] with [AgreeDisagreeDialogContent].
class PaymentModeConfirmationDialog extends StatelessWidget {
  /// 'pay_by_bank' → Bank Transfer dialog, 'card' → Debit Card dialog
  final String paymentMode;

  const PaymentModeConfirmationDialog({super.key, required this.paymentMode});

  @override
  Widget build(BuildContext context) {
    final content = AgreeDisagreeDialogContent.byPaymentMode(paymentMode);
    return AgreeDisagreeDialog(
      content: content,
      backLabel: 'Back',
      agreeLabel: 'Yes, I Agree',
    );
  }

  /// Shows the confirmation dialog with blurred background.
  /// Returns true if user taps "Yes, I Agree", false if "Back".
  static Future<bool?> show(BuildContext context, String paymentMode) {
    final content = AgreeDisagreeDialogContent.byPaymentMode(paymentMode);
    return AgreeDisagreeDialog.show(
      context,
      content: content,
      backLabel: 'Back',
      agreeLabel: 'Yes, I Agree',
      barrierLabel: 'payment-mode-confirm',
    );
  }
}

class _PerforatedDivider extends StatelessWidget {
  const _PerforatedDivider();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.outlineVariant;
    return SizedBox(
      width: double.infinity,
      height: 28,
      child: CustomPaint(
        painter: _DashedLinePainter(color: color),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  const _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const double dashWidth = 10.0;
    const double dashSpace = 6.0;
    double x = 0;
    final double y = size.height / 2;
    while (x < size.width) {
      final double x2 = (x + dashWidth).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, y), Offset(x2, y), paint);
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) => false;
}

class _BottomActionBar extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onAgree;
  final String backLabel;
  final String agreeLabel;

  const _BottomActionBar({
    required this.onBack,
    required this.onAgree,
    required this.backLabel,
    required this.agreeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: Container(
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.50),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => CommonButton(
                    text: backLabel,
                    onPressed: onBack,
                    isOutlined: true,
                    height: 50,
                    width: constraints.maxWidth,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => CommonButton(
                    text: agreeLabel,
                    onPressed: onAgree,
                    isOutlined: false,
                    height: 50,
                    width: constraints.maxWidth,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
