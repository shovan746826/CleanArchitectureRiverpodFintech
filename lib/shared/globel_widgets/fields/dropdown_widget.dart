import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

class DropdownWidget<T> extends StatefulWidget {
  final String? labelText;
  final String? hintText;
  final String? errorText;
  final T? selectedValue;
  final List<DropdownOption<T>> options;
  final ValueChanged<T?> onChanged;
  final Widget? prefixIconWhenEmpty;
  final Widget? prefixIcon;
  final Widget Function(T value)? selectedDisplayBuilder;
  final Widget Function(T value)? optionDisplayBuilder;
  final double? borderRadius;

  const DropdownWidget({
    super.key,
    this.labelText,
    this.hintText,
    this.errorText,
    this.selectedValue,
    required this.options,
    required this.onChanged,
    this.prefixIconWhenEmpty,
    this.prefixIcon,
    this.selectedDisplayBuilder,
    this.optionDisplayBuilder,
    this.borderRadius,
  });

  @override
  State<DropdownWidget<T>> createState() => _DropdownWidgetState<T>();
}

class _DropdownWidgetState<T> extends State<DropdownWidget<T>>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _selectOption(T value) {
    widget.onChanged(value);
    _toggleDropdown();
  }

  String _getDisplayText() {
    if (widget.selectedValue == null) {
      return widget.hintText ?? 'Select an option';
    }
    final selectedOption = widget.options.firstWhere(
      (option) => option.value == widget.selectedValue,
      orElse: () => widget.options.first,
    );
    return selectedOption.label;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null) ...[
          Text(
            widget.labelText!,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: theme.textTheme.titleMedium?.color,
            ),
          ),
          const SizedBox(height: 12),
        ],
        // Dropdown Field + Options List (unified container)
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 28),
            border: Border.all(
              color: widget.errorText != null
                  ? theme.colorScheme.error
                  : theme.dividerColor,
              width: widget.errorText != null ? 1.5 : 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: _toggleDropdown,
                  child: Container(
                    height: 56,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (widget.prefixIcon != null ||
                            (widget.selectedValue == null &&
                                widget.prefixIconWhenEmpty != null)) ...[
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: widget.prefixIcon ??
                                widget.prefixIconWhenEmpty,
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: widget.selectedValue != null &&
                                  widget.selectedDisplayBuilder != null
                              ? widget.selectedDisplayBuilder!(
                                  widget.selectedValue as T)
                              : Text(
                                  _getDisplayText(),
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 16,
                                    color: widget.selectedValue == null
                                        ? AppColors.deactiveText
                                        : AppColors.activeText,
                                  ),
                                ),
                        ),
                        Icon(
                          _isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          size: 24,
                          color: AppColors.activeText,
                        ),
                      ],
                    ),
                  ),
                ),
                SizeTransition(
                  sizeFactor: _animation,
                  axisAlignment: -1.0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.borderColor,
                      ),
                      ...widget.options.asMap().entries.map((entry) {
                        final index = entry.key;
                        final option = entry.value;
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (index > 0)
                              Divider(
                                height: 1,
                                thickness: 1,
                                color: AppColors.borderColor,
                              ),
                            InkWell(
                              onTap: () => _selectOption(option.value),
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                color: option.value == widget.selectedValue
                                    ? AppColors.primaryLight
                                    : Colors.white,
                                child: Row(
                                  children: [
                                    if (widget.optionDisplayBuilder != null)
                                      Expanded(
                                        child: widget.optionDisplayBuilder!(
                                            option.value),
                                      )
                                    else
                                      Expanded(
                                        child: Text(
                                          option.label,
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(
                                            fontSize: 16,
                                            color: AppColors.activeText,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class DropdownOption<T> {
  final T value;
  final String label;

  const DropdownOption({
    required this.value,
    required this.label,
  });
}

