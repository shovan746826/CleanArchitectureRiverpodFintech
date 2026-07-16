import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/constants.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/cards/common_card.dart';

/// Reusable receiver/contact card for the Send flow.
class ContactCard extends StatelessWidget {
  final String name;
  final String phoneNumber;
  final String bankName;
  final String country;
  final String? imageUrl;
  final EdgeInsetsGeometry margin;
  final VoidCallback? onEdit;
  final VoidCallback? onTap;

  const ContactCard({
    super.key,
    required this.name,
    required this.phoneNumber,
    required this.bankName,
    required this.country,
    this.imageUrl,
    this.margin = const EdgeInsets.only(bottom: 12),
    this.onEdit,
    this.onTap,
  });

  static Widget _greenDot() =>
      const CircleAvatar(radius: 4, backgroundColor: AppColors.primary);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelColor = AppColors.deactiveText;

    return CommonCard(
      margin: margin,
      borderRadius: 10,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      color: theme.cardColor,
      boxShadow: [
        BoxShadow(
          color: theme.shadowColor.withValues(alpha: 0.06),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
      onTap: onTap,
      useInkWell: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Avatar + Name/Phone + Edit button
          Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: SizedBox(
                        width: 48,
                        height: 40,
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: _buildAvatar(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.activeText,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            phoneNumber,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              color: labelColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: onEdit,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 0,
                        ),
                        minimumSize: const Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        foregroundColor: AppColors.primary,
                      ),
                      child: Text(
                        'Edit',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Middle: ACCOUNT PAYEE • Bank name
                Row(
                  children: [
                    Text(
                      'ACCOUNT PAYEE',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: labelColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _greenDot(),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        bankName.toUpperCase(),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: labelColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Bottom: Country | Active
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      country,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.activeText,
                      ),
                    ),
                    Text(
                      'Active',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildAvatar() {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: SizedBox(
          width: 30,
          height: 30,
          child: Image.network(
            imageUrl!,
            fit: BoxFit.cover,
          ),
        ),
      );
    }
    return SvgPicture.asset(
      AssetPaths.avatarIcon,
      width: 32,
      height: 32,
      fit: BoxFit.contain,
      colorFilter: const ColorFilter.mode(
        AppColors.primary,
        BlendMode.srcIn,
      ),
    );
  }
}
