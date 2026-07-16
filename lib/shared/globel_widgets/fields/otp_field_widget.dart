import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

/// Controller for managing OTP input state.
class OtpFieldController extends ChangeNotifier {
  OtpFieldController({this.length = 4});

  /// Total number of OTP digits.
  final int length;

  String _code = '';
  bool _obscureText = false;

  /// Current OTP value.
  String get code => _code;

  /// Whether the digits are obscured.
  bool get obscureText => _obscureText;

  /// Index of the "active" circle (next digit position).
  int get activeIndex => _code.length.clamp(0, length - 1);

  /// Whether all digits are filled.
  bool get isComplete => _code.length == length;

  /// Add a digit to the OTP (if there is room).
  void addDigit(String digit) {
    if (_code.length >= length) return;
    if (digit.length != 1) return;

    _code += digit;
    notifyListeners();
  }

  /// Remove the last digit from the OTP.
  void removeLastDigit() {
    if (_code.isEmpty) return;
    _code = _code.substring(0, _code.length - 1);
    notifyListeners();
  }

  /// Clear all digits.
  void clear() {
    if (_code.isEmpty) return;
    _code = '';
    notifyListeners();
  }

  /// Set obscuring state for the digits.
  void setObscureText(bool value) {
    if (_obscureText == value) return;
    _obscureText = value;
    notifyListeners();
  }
}

/// Circular OTP fields row matching the provided design.
///
/// This widget is purely visual and is driven by [OtpFieldController].
/// It does **not** show the system keyboard; instead, you should pair it
/// with a custom numpad (see `CustomNumberPad`) and call controller methods.
class OtpFieldWidget extends StatelessWidget {
  final OtpFieldController controller;
  final double size;
  final double spacing;
  final Duration animationDuration;

  /// Called when OTP input is complete (all digits filled).
  final ValueChanged<String>? onCompleted;

  /// When true, all circles show an error border color.
  final bool hasError;

  const OtpFieldWidget({
    super.key,
    required this.controller,
    this.size = 56,
    this.spacing = 12,
    this.animationDuration = const Duration(milliseconds: 180),
    this.onCompleted,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        // Fire completion callback if needed.
        if (controller.isComplete && onCompleted != null) {
          onCompleted!(controller.code);
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(controller.length, (index) {
            final isFilled = index < controller.code.length;
            final isActive = index == controller.activeIndex && !controller.isComplete;

            final displayChar = isFilled
                ? (controller.obscureText ? '•' : controller.code[index])
                : '';

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing / 2),
              child: AnimatedContainer(
                duration: animationDuration,
                curve: Curves.easeOut,
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(
                    color: hasError
                        ? AppColors.error
                        : isActive
                            ? AppColors.primary
                            : (isFilled
                                ? AppColors.borderColorDark
                                : theme.dividerColor),
                    width: isActive ? 2 : 1,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: AnimatedDefaultTextStyle(
                  duration: animationDuration,
                  style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: theme.textTheme.titleMedium?.color,
                      ) ??
                      const TextStyle(fontSize: 20),
                  child: Text(displayChar),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}


