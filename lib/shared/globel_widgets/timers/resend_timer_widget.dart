import 'dart:async';

import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

/// A reusable resend timer widget.
///
/// Displays text in the format:
/// `Resend Code(02:00 Min)` while counting down,
/// and `Resend Code` once the time is over.
///
/// When the countdown finishes, the text becomes tappable and
/// [onResend] is triggered. After calling [onResend], the timer
/// automatically restarts.
class ResendTimerWidget extends StatefulWidget {
  /// Total countdown duration. Defaults to 2 minutes.
  final Duration duration;

  /// Called when the user taps on "Resend Code" after the countdown ends.
  final VoidCallback? onResend;

  /// Optional custom label for the "Resend Code" text.
  final String resendLabel;

  const ResendTimerWidget({
    super.key,
    this.duration = const Duration(minutes: 2),
    this.onResend,
    this.resendLabel = 'Resend Code',
  });

  @override
  State<ResendTimerWidget> createState() => _ResendTimerWidgetState();
}

class _ResendTimerWidgetState extends State<ResendTimerWidget> {
  Timer? _timer;
  late Duration _remaining;
  bool _isCountingDown = true;

  @override
  void initState() {
    super.initState();
    _resetTimer();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _resetTimer() {
    _remaining = widget.duration;
    _isCountingDown = true;
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;

      setState(() {
        final secondsLeft = _remaining.inSeconds - 1;
        if (secondsLeft <= 0) {
          _remaining = Duration.zero;
          _isCountingDown = false;
          timer.cancel();
        } else {
          _remaining = Duration(seconds: secondsLeft);
        }
      });
    });
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _handleTap() {
    if (_isCountingDown) return;

    widget.onResend?.call();

    setState(() {
      _resetTimer();
    });
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final timerText = _isCountingDown
        ? '${widget.resendLabel}(${_formatDuration(_remaining)} Min)'
        : widget.resendLabel;

    final textStyle = theme.textTheme.bodySmall?.copyWith(
      color: AppColors.primary,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    );

    return GestureDetector(
      onTap: _isCountingDown ? null : _handleTap,
      behavior: HitTestBehavior.opaque,
      child: Text(
        timerText,
        style: textStyle,
        textAlign: TextAlign.center,
      ),
    );
  }
}

