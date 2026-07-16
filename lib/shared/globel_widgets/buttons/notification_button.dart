import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/asset_paths.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/app_colors.dart';

import 'common_round_button.dart';

class NotificationButton extends StatelessWidget {
  final int? badgeCount;

  const NotificationButton({
    super.key,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    final icon = SvgPicture.asset(
      AssetPaths.notificationIcon,
      width: 20,
      height: 20,
      colorFilter: const ColorFilter.mode(
        Colors.white,
        BlendMode.srcIn,
      ),
    );

    final button = CommonRoundButton(
      size: 42,
      backgroundColor: AppColors.primary,
      icon: icon,
      onPressed: () {}, // context.pushNamed(RouteNames.notifications)
    );

    if (badgeCount == null || badgeCount! <= 0) {
      return button;
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        button,
        Positioned(
          top: 4,
          right: 4,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: AppColors.error,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              badgeCount! > 99 ? '99+' : '$badgeCount',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
