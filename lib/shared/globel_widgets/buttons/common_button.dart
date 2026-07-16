// import 'package:flutter/material.dart';
// import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

// class CommonButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isOutlined;
//   final bool enabled;
//   final double? width;
//   final double height;
//   final Color? backgroundColor;
//   final double? fontSize;

//   const CommonButton({
//     super.key,
//     required this.text,
//     this.onPressed,
//     this.isOutlined = false,
//     this.enabled = true,
//     this.width = 250,
//     this.height = 60,
//     this.backgroundColor,
//     this.fontSize,
//   });

//   bool get _isEnabled => enabled && onPressed != null;

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     if (!_isEnabled) {
//       return _buildDisabledButton(context, theme);
//     }

//     return SizedBox(
//       width: width,
//       height: height,
//       child: isOutlined
//           ? OutlinedButton(
//               onPressed: onPressed,
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: AppColors.activeText,
//                 side: BorderSide(color: Colors.grey.shade300, width: 1.2),
//                 shape: const StadiumBorder(),
//               ),
//               child: Text(
//                 text,
//                 style: theme.textTheme.titleMedium?.copyWith(
//                   fontSize: fontSize ?? 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             )
//           : ElevatedButton(
//               onPressed: onPressed,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: backgroundColor ?? theme.primaryColor,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: const StadiumBorder(),
//               ),
//               child: Text(
//                 text,
//                 style: theme.textTheme.titleMedium?.copyWith(
//                   fontSize: fontSize ?? 16,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//     );
//   }

//   Widget _buildDisabledButton(BuildContext context, ThemeData theme) {
//     final radius = height / 2; // Stadium / pill shape

//     return SizedBox(
//       width: width,
//       height: height,
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white.withValues(alpha: 0.7), // Solid white interior
//           borderRadius: BorderRadius.circular(radius),
//           border: Border.all(
//             color: AppColors.borderColor,
//             width: 1,
//           ),
//           boxShadow: [
//             // Top-left highlight (simulates light source from top-left)
//             BoxShadow(
//               color: Colors.white.withValues(alpha: 0.8), // Very light highlight
//               offset: const Offset(-2, -2),
//               blurRadius: 4,
//               spreadRadius: 0,
//             ),
//             // Bottom-right shadow (simulates recessed/debossed look)
//             BoxShadow(
//               color: Colors.black.withValues(alpha: 0.1), // Soft dark shadow
//               offset: const Offset(2, 2),
//               blurRadius: 6,
//               spreadRadius: 0,
//             ),
//           ],
//         ),
//         alignment: Alignment.center,
//         child: Text(
//           text,
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontSize: fontSize ?? 16,
//             fontWeight: FontWeight.w600,
//             color: AppColors.activeText,
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isOutlined = false,
    this.enabled = true,
    this.isLoading = false,
    this.width,
    this.height = 56,
    this.backgroundColor,
    this.fontSize,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isOutlined;
  final bool enabled;
  final bool isLoading;
  final double? width;
  final double height;
  final Color? backgroundColor;
  final double? fontSize;

  bool get _isEnabled => enabled && onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: isLoading
          ? _buildLoadingButton(theme)
          : (_isEnabled ? _buildActiveButton(theme) : _buildDisabledButton(theme)),
    );
  }

  Widget _buildLoadingButton(ThemeData theme) {
    return _buildInactiveShell(
      theme,
      child: SizedBox(
        width: 32,
        height: 32,
        child: CircularProgressIndicator(
          color: AppColors.primary,
          strokeWidth: 2.5,
        ),
      ),
    );
  }

  Widget _buildActiveButton(ThemeData theme) {
    final textStyle = theme.textTheme.titleMedium?.copyWith(
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.w600,
    );

    if (isOutlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.activeText,
          side: BorderSide(
            color: AppColors.borderColor,
            width: 1.2,
          ),
          shape: const StadiumBorder(),
        ),
        child: Text(text, style: textStyle),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
          shape: const StadiumBorder(),
      ),
      child: Text(
        text,
        style: textStyle?.copyWith(color: Colors.white),
      ),
    );
  }

  Widget _buildDisabledButton(ThemeData theme) {
    return _buildInactiveShell(
      theme,
      child: Text(
        text,
        style: theme.textTheme.titleMedium?.copyWith(
          fontSize: fontSize ?? 16,
          fontWeight: FontWeight.w600,
          color: AppColors.activeText,
        ),
      ),
    );
  }

  Widget _buildInactiveShell(ThemeData theme, {required Widget child}) {
    final radius = height / 2;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: AppColors.borderColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.8),
            offset: const Offset(-2, -2),
            blurRadius: 4,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            offset: const Offset(2, 2),
            blurRadius: 6,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
