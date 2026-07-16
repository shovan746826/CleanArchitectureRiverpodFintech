
import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/app_colors.dart';

class CustomDropdownOption<T> {
  final T value;
  final String label;
  final Widget? leading;

  const CustomDropdownOption({
    required this.value,
    required this.label,
    this.leading,
  });
}

class CustomDropdownWidget<T> extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final T? selectedValue;
  final List<CustomDropdownOption<T>> options;
  final bool isOpen;
  final VoidCallback onToggle;
  final Function(T value) onSelect;
  final Function(String)? onSearchChanged;
  final bool hasSearch;
  final Widget? prefixIcon;
  final ScrollController? scrollController;

  final String? Function(T?)? validator;
  final AutovalidateMode autovalidateMode;

  final Color enabledBorderColor;
  final Color focusedBorderColor;
  final Color errorBorderColor;
  final Color backgroundColor;

  const CustomDropdownWidget({
    super.key,
    this.labelText,
    this.hintText,
    this.selectedValue,
    required this.options,
    required this.isOpen,
    required this.onToggle,
    required this.onSelect,
    this.onSearchChanged,
    this.hasSearch = false,
    this.prefixIcon,
    this.scrollController,
    this.validator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.enabledBorderColor = const Color(0xFFE0E0E0),
    this.focusedBorderColor = AppColors.primary,
    this.errorBorderColor = AppColors.error,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      validator: validator,
      initialValue: selectedValue,
      autovalidateMode: autovalidateMode,
      builder: (field) {
        final borderColor = field.hasError
            ? errorBorderColor
            : isOpen
                ? focusedBorderColor.withOpacity(0.5)
                : enabledBorderColor;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (labelText != null) ...[
              Text(
                labelText!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
            ],

            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: isOpen
                    ? BorderRadius.circular(12)
                    : BorderRadius.circular(50),
                border: Border.all(
                  color: borderColor,
                  width: field.hasError ? 1.2 : 1,
                ),
                boxShadow: isOpen
                    ? [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: onToggle,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          if (prefixIcon != null) ...[
                            prefixIcon!,
                            const SizedBox(width: 10),
                          ],

                          Expanded(
                            child: Text(
                              _getLabelFromValue() ?? hintText ?? 'Select',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: selectedValue == null
                                    ? Colors.grey
                                    : Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),

                          AnimatedRotation(
                            turns: isOpen ? 0.5 : 0,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOut,
                            child: const Icon(
                              Icons.keyboard_arrow_down,
                              size: 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  ClipRect(
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: isOpen
                          ? Column(
                              children: [
                                const Divider(
                                  height: 1,
                                  color: AppColors.pendingButtonBackground,
                                ),

                                if (hasSearch)
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: TextField(
                                      onChanged: onSearchChanged,
                                      decoration: InputDecoration(
                                        hintText: 'Search...',
                                        prefixIcon: const Icon(
                                          Icons.search,
                                          size: 20,
                                        ),
                                        contentPadding: EdgeInsets.zero,
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: enabledBorderColor,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: focusedBorderColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxHeight: 250,
                                  ),
                                  child: options.isEmpty
                                      ? const Padding(
                                          padding: EdgeInsets.all(16),
                                          child: Text(
                                            'No data found',
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        )
                                      : ListView.separated(
                                          shrinkWrap: true,
                                          controller: scrollController,
                                          physics:
                                              const BouncingScrollPhysics(),
                                          itemCount: options.length,
                                          separatorBuilder: (_, _) =>
                                              const Divider(
                                            height: 1,
                                            color: AppColors
                                                .pendingButtonBackground,
                                          ),
                                          itemBuilder: (context, index) {
                                            final option = options[index];
                                            final isSelected =
                                                option.value == selectedValue;

                                            return AnimatedContainer(
                                              duration: const Duration(
                                                milliseconds: 180,
                                              ),
                                              color: isSelected
                                                  ? AppColors.primary
                                                      .withOpacity(0.1)
                                                  : Colors.transparent,
                                              child: ListTile(
                                                leading: option.leading,
                                                title: Text(
                                                  option.label,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                selected: isSelected,
                                                trailing: isSelected
                                                    ? const Icon(
                                                        Icons.check_circle,
                                                        color:
                                                            AppColors.primary,
                                                        size: 20,
                                                      )
                                                    : null,
                                                onTap: () {
                                                  field.didChange(option.value);
                                                  onSelect(option.value);
                                                },
                                              ),
                                            );
                                          },
                                        ),
                                ),
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),

            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(
                  top: 6,
                  left: 16,
                ),
                child: Text(
                  field.errorText ?? "",
                  style: TextStyle(
                    color: errorBorderColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  String? _getLabelFromValue() {
    try {
      return options
          .firstWhere((element) => element.value == selectedValue)
          .label;
    } catch (_) {
      return null;
    }
  }
}