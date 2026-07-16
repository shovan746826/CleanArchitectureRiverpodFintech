import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/app_colors.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/cards/common_card.dart';

class ProfileCard extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String? subtitle;
  final String? imageUrl;

  const ProfileCard({
    super.key,
    required this.firstName,
    required this.lastName,
    this.subtitle,
    this.imageUrl,
  });

  String get _initials {
    final firstInitial = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final lastInitial = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$firstInitial$lastInitial';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CommonCard(
      padding: const EdgeInsets.all(12),
      borderRadius: 16,
      color: AppColors.primaryDark,
      child: Row(
        children: [
          _buildAvatar(theme),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$firstName $lastName',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(ThemeData theme) {
    final borderRadius = BorderRadius.circular(25);

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: SizedBox(
          width: 50,
          height: 50,
          child: Image.network(
            imageUrl!,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: borderRadius,
      ),
      alignment: Alignment.center,
      child: Text(
        _initials,
        style: theme.textTheme.titleLarge?.copyWith(
          color: AppColors.primaryDark,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}


