import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

class LoadingWidget extends StatelessWidget {
  final bool isLoading;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final Widget? child;

  const LoadingWidget({
    super.key,
    required this.isLoading,
    this.backgroundColor,
    this.indicatorColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ?child,
        if (isLoading)
          Container(
            color: backgroundColor ?? Colors.black.withValues(alpha: 0.3),
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  indicatorColor ?? AppColors.primary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

