import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';


class ErrorMessageView extends StatelessWidget {
  const ErrorMessageView({
    super.key,
    required this.theme,
    this.type = false,
    required this.errorMessage,
  });

  final ThemeData theme;
  final String errorMessage;
  final bool type;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: type  ?  AppColors.primary.withValues(alpha: 0.1) : theme.colorScheme.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Icon(
              type ? Icons.add_alert : Icons.error_outline,
              color: type ? AppColors.primary : theme.colorScheme.error,
              size: 16,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                errorMessage,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 15,
                  color: type ? AppColors.textColor : theme.colorScheme.error,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}