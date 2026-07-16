import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/fields/common_input_decoration.dart';

import '../../../core/constants/app_constants.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool hideLengthCounter;

  /// Standard prefix icon — rendered inside a 20×20 SizedBox with left/right padding.
  final Widget? prefixIcon;

  /// Raw prefix widget — passed directly as prefixIcon with no size wrapping.
  /// Use this when you need full control over the prefix layout (e.g. calling code + divider).
  final Widget? rawPrefixWidget;

  final Widget? suffixIcon;
  final double? borderRadius;
  final String? errorText;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final bool? autofocus;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onFieldSubmitted;

  /// Key for the inner [TextFormField], separate from the widget key.
  final Key? fieldKey;

  const CommonTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.errorText,
    this.keyboardType,
    this.obscureText = false,
    this.onChanged,
    this.onTap,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.hideLengthCounter = false,
    this.prefixIcon,
    this.rawPrefixWidget,
    this.suffixIcon,
    this.borderRadius,
    this.validator,
    this.autovalidateMode,
    this.focusNode,
    this.inputFormatters,
    this.autofocus,
    this.autofillHints,
    this.onFieldSubmitted,
    this.fieldKey,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final Widget? resolvedPrefix;
    final BoxConstraints? resolvedPrefixConstraints;

    if (rawPrefixWidget != null) {
      resolvedPrefix = rawPrefixWidget;
      resolvedPrefixConstraints = const BoxConstraints(minHeight: 56);
    } else if (prefixIcon != null) {
      resolvedPrefix = Padding(
        padding: const EdgeInsets.only(left: 16, right: 12),
        child: SizedBox(
          width: 20,
          height: 20,
          child: prefixIcon,
        ),
      );
      resolvedPrefixConstraints = const BoxConstraints(
        minWidth: 48,
        minHeight: 20,
      );
    } else {
      resolvedPrefix = null;
      resolvedPrefixConstraints = null;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) ...[
          Text(
            labelText!,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: theme.textTheme.titleMedium?.color,
            ),
          ),
          const SizedBox(height: 12),
        ],
        ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (minLines ?? maxLines ?? 1) == 1 ? 56 : 0,
          ),
          child: TextFormField(
            key: fieldKey,
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            onChanged: onChanged,
            onTap: onTap,
            enabled: enabled,
            readOnly: readOnly,
            maxLines: maxLines,
            minLines: minLines ?? 1,
            maxLength: maxLength,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            buildCounter: hideLengthCounter
                ? (context,
                        {required currentLength,
                        required isFocused,
                        maxLength}) =>
                    null
                : null,
            validator: validator,
            autovalidateMode: autovalidateMode,
            focusNode: focusNode,
            inputFormatters: inputFormatters,
            autofocus: autofocus ?? false,
            autofillHints: autofillHints,
            onFieldSubmitted: onFieldSubmitted,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontSize: 16,
              color: theme.textTheme.bodyLarge?.color,
            ),
            decoration: commonPillInputDecoration(
              context,
              hintText: hintText,
              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                color: theme.textTheme.bodySmall?.color,
                fontSize: 16,
              ),
              prefixIcon: resolvedPrefix,
              prefixIconConstraints: resolvedPrefixConstraints,
              suffixIcon: suffixIcon,
              suffixIconConstraints: suffixIcon != null
                  ? const BoxConstraints(minWidth: 48, minHeight: 48)
                  : null,
              borderRadius: borderRadius ?? AppConstants.appTextFieldBorder,
              errorText: errorText,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
}
