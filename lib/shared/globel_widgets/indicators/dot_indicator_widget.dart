import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/constants.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

class DotIndicatorWidget extends StatelessWidget {
  final int currentIndex;
  final int itemCount;
  final double size;

  const DotIndicatorWidget({
    super.key,
    required this.currentIndex,
    required this.itemCount,
    this.size = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        itemCount,
        (index) => _buildDotIndicator(index == currentIndex),
      ),
    );
  }

  Widget _buildDotIndicator(bool isActive) {
    return AnimatedContainer(
      duration: AppDurations.animationNormal,
      margin: const EdgeInsets.symmetric(horizontal: 2.0),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.primaryDark : Colors.transparent,
        border: Border.all(
          color: AppColors.primaryDark,
          width: 1.5,
        ),
      ),
    );
  }
}