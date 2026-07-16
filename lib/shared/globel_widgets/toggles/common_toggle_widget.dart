import 'package:flutter/material.dart';

/// A reusable two-option toggle (e.g. Yes / No).
///
/// Example:
/// ```dart
/// CommonToggleWidget(
///   value: isEnabled,
///   onChanged: (v) => setState(() => isEnabled = v),
///   activeLabel: 'Yes',
///   inactiveLabel: 'No',
/// )
/// ```
class CommonToggleWidget extends StatelessWidget {
  const CommonToggleWidget({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeLabel = 'Yes',
    this.inactiveLabel = 'No',
    this.height = 32,
    this.padding = const EdgeInsets.symmetric(horizontal: 4),
    this.activeColor,
    this.inactiveBackgroundColor,
    this.inactiveTextColor,
    this.activeTextColor,
    this.borderColor,
  });

  /// Current state of the toggle.
  final bool value;

  /// Called when the user toggles between the two options.
  final ValueChanged<bool> onChanged;

  /// Label shown for the `true` state.
  final String activeLabel;

  /// Label shown for the `false` state.
  final String inactiveLabel;

  /// Overall height of the pill.
  final double height;

  /// Outer horizontal padding inside the pill.
  final EdgeInsetsGeometry padding;

  /// Background color of the active side. Defaults to theme.primaryColor.
  final Color? activeColor;

  /// Background color of the inactive side. Defaults to Colors.white.
  final Color? inactiveBackgroundColor;

  /// Text color of the inactive side. Defaults to a medium grey.
  final Color? inactiveTextColor;

  /// Text color of the active side. Defaults to Colors.white.
  final Color? activeTextColor;

  /// Outline color of the whole pill. Defaults to a light grey.
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color resolvedActiveColor = activeColor ?? theme.primaryColor;
    final Color resolvedInactiveBg =
        inactiveBackgroundColor ?? Colors.white;
    final Color resolvedInactiveText =
        inactiveTextColor ?? Colors.grey.shade600;
    final Color resolvedActiveText = activeTextColor ?? Colors.white;
    final Color resolvedBorderColor =
        borderColor ?? Colors.grey.shade300;

    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: resolvedInactiveBg,
        borderRadius: BorderRadius.circular(height),
        border: Border.all(color: resolvedBorderColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ToggleSide(
              isActive: value,
              label: activeLabel,
              activeColor: resolvedActiveColor,
              inactiveBg: resolvedInactiveBg,
              inactiveTextColor: resolvedInactiveText,
              activeTextColor: resolvedActiveText,
              onTap: () {
                if (!value) {
                  onChanged(true);
                }
              },
            ),
          ),
          Expanded(
            child: _ToggleSide(
              isActive: !value,
              label: inactiveLabel,
              activeColor: resolvedActiveColor,
              inactiveBg: resolvedInactiveBg,
              inactiveTextColor: resolvedInactiveText,
              activeTextColor: resolvedActiveText,
              onTap: () {
                if (value) {
                  onChanged(false);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
class _ToggleSide extends StatelessWidget {
  const _ToggleSide({
    required this.isActive,
    required this.label,
    required this.activeColor,
    required this.inactiveBg,
    required this.inactiveTextColor,
    required this.activeTextColor,
    required this.onTap,
  });

  final bool isActive;
  final String label;
  final Color activeColor;
  final Color inactiveBg;
  final Color inactiveTextColor;
  final Color activeTextColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isActive ? activeColor : inactiveBg,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Center(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isActive ? activeTextColor : inactiveTextColor,
              fontWeight:
                  isActive ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}





