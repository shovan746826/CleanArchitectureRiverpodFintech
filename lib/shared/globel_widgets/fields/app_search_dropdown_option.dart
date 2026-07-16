import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/app_colors.dart';

class AppSearchDropdownOption<T> {
  final T value;
  final String label;
  final String? subtitle;
  final Widget? leading;

  const AppSearchDropdownOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.leading,
  });
}

class AppSearchDropdown<T> extends StatelessWidget {
  const AppSearchDropdown({
    super.key,
    this.labelText,
    this.hintText,
    required this.selectedValue,
    required this.options,
    required this.isOpen,
    required this.onToggle,
    required this.onSelect,
    this.onSearchChanged,
    this.validator,
    this.hasSearch = true,
    this.isLoading = false,
    this.enabled = true,
    this.searchHintText = 'Search...',
    this.emptyText = 'No data found',
    this.loadingText = 'Searching...',
    this.prefixIcon,
    this.scrollController,
    this.maxDropdownHeight = 300,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.selectedLabel,
  });

  final String? labelText;
  final String? hintText;

  final T? selectedValue;
  final List<AppSearchDropdownOption<T>> options;

  final bool isOpen;
  final bool hasSearch;
  final bool isLoading;
  final bool enabled;

  final VoidCallback onToggle;
  final ValueChanged<T> onSelect;
  final ValueChanged<String>? onSearchChanged;

  final String? Function(T?)? validator;
  final AutovalidateMode autovalidateMode;

  final String searchHintText;
  final String emptyText;
  final String loadingText;

  final Widget? prefixIcon;
  final ScrollController? scrollController;
  final double maxDropdownHeight;
  final String? selectedLabel;

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      initialValue: selectedValue,
      validator: validator,
      autovalidateMode: autovalidateMode,
      builder: (field) {
        final hasError = field.hasError;

        final BorderRadius dropdownRadius = BorderRadius.circular(
          isOpen ? 18 : 50,
        );

        final Color borderColor = hasError
            ? AppColors.error
            : AppColors.deactiveText.withOpacity(isOpen ? 0.5 : 0.5);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (labelText != null) ...[
              Text(
                labelText!,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF344054),
                ),
              ),
              const SizedBox(height: 8),
            ],

            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              clipBehavior: Clip.antiAlias,

              /// Background + shadow only
              decoration: BoxDecoration(
                color: enabled ? Colors.white : const Color(0xFFF9FAFB),
                borderRadius: dropdownRadius,
                // boxShadow: isOpen ? [
                //         BoxShadow(
                //           color: AppColors.primary.withOpacity(0.10),
                //           blurRadius: 18,
                //           offset: const Offset(0, 8),
                //         ),
                //       ]
                //     : [
                //         BoxShadow(
                //           color: Colors.black.withOpacity(0.03),
                //           blurRadius: 8,
                //           offset: const Offset(0, 3),
                //         ),
                //       ],
              ),

              /// Important fix:
              /// Border foregroundDecoration e dile ListView/selected item
              /// border cover korte parbe na.
              foregroundDecoration: BoxDecoration(
                borderRadius: dropdownRadius,
                border: Border.all(
                  color: borderColor,
                  width: hasError || isOpen ? 1.2 : 1,
                ),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      borderRadius: dropdownRadius,
                      onTap: enabled ? onToggle : null,
                      child: Padding(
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
                                      ? const Color(0xFF98A2B3)
                                      : const Color(0xFF101828),
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),

                            const SizedBox(width: 8),

                            AnimatedRotation(
                              turns: isOpen ? 0.5 : 0,
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeOut,
                              child: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 28,
                                color: Color(0xFF667085),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  ClipRect(
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: isOpen
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Divider(
                                  height: 1,
                                  color: Color(0xFFEAECF0),
                                ),

                                if (hasSearch) ...[
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      12,
                                      12,
                                      12,
                                      8,
                                    ),
                                    child: TextField(
                                      enabled: enabled,
                                      onChanged: onSearchChanged,
                                      textInputAction: TextInputAction.search,
                                      decoration: InputDecoration(
                                        hintText: searchHintText,
                                        hintStyle: const TextStyle(
                                          color: Color(0xFF98A2B3),
                                          fontSize: 14,
                                        ),
                                        prefixIcon: const Icon(
                                          Icons.search_rounded,
                                          size: 20,
                                          color: Color(0xFF667085),
                                        ),
                                        filled: true,
                                        fillColor: const Color(0xFFF9FAFB),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 12,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                            color: Color(0xFFEAECF0),
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],

                                ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxHeight: maxDropdownHeight,
                                  ),
                                  child: _DropdownBody<T>(
                                    options: options,
                                    selectedValue: selectedValue,
                                    isLoading: isLoading,
                                    emptyText: emptyText,
                                    loadingText: loadingText,
                                    scrollController: scrollController,
                                    onSelect: (value) {
                                      field.didChange(value);
                                      onSelect(value);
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

            if (hasError) ...[
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  field.errorText ?? '',
                  style: const TextStyle(
                    color: AppColors.error,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  String? _getLabelFromValue() {
    final label = selectedLabel?.trim();
    if (label != null && label.isNotEmpty) {
      return label;
    }

    try {
      return options
          .firstWhere((element) => element.value == selectedValue)
          .label;
    } catch (_) {
      return null;
    }
  }
}

class _DropdownBody<T> extends StatelessWidget {
  const _DropdownBody({
    required this.options,
    required this.selectedValue,
    required this.isLoading,
    required this.emptyText,
    required this.loadingText,
    required this.scrollController,
    required this.onSelect,
  });

  final List<AppSearchDropdownOption<T>> options;
  final T? selectedValue;
  final bool isLoading;
  final String emptyText;
  final String loadingText;
  final ScrollController? scrollController;
  final ValueChanged<T> onSelect;

  @override
  Widget build(BuildContext context) {
    if (isLoading && options.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: 28,
              width: 28,
              child: CircularProgressIndicator(strokeWidth: 2.4),
            ),
            const SizedBox(height: 10),
            Text(
              loadingText,
              style: const TextStyle(
                color: Color(0xFF667085),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    if (options.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(
                Icons.search_off_rounded,
                color: Color(0xFF98A2B3),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              emptyText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF667085),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return Stack(
      children: [
        ListView.separated(
          shrinkWrap: true,
          controller: scrollController,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: options.length,
          separatorBuilder: (_, _) => const Divider(
            height: 1,
            color: Color(0xFFF2F4F7),
          ),
          itemBuilder: (context, index) {
            final item = options[index];
            final isSelected = item.value == selectedValue;

            return Material(
              color: isSelected
                  ? AppColors.primary.withOpacity(0.08)
                  : Colors.white,
              child: InkWell(
                onTap: () => onSelect(item.value),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  color: Colors.transparent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      if (item.leading != null) ...[
                        item.leading!,
                        const SizedBox(width: 10),
                      ] else ...[
                        Container(
                          height: 34,
                          width: 34,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary.withOpacity(0.12)
                                : const Color(0xFFF2F4F7),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Icon(
                            Icons.location_city_rounded,
                            size: 18,
                            color: isSelected
                                ? AppColors.primary
                                : const Color(0xFF667085),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: const Color(0xFF101828),
                              ),
                            ),
                            if (item.subtitle != null &&
                                item.subtitle!.trim().isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                item.subtitle!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF667085),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      if (isSelected)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        if (isLoading)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(
              minHeight: 2,
            ),
          ),
      ],
    );
  }
}