import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

const double kBackButtonSize = 32;
const double kBackButtonHorizontalPadding = 16;
const double kBackButtonTopPadding = 8;
const EdgeInsets kBackButtonHeaderPadding =
    EdgeInsets.fromLTRB(16, 8, 16, 0);
const double kBackButtonAppBarLeadingWidth = 56;

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;

  const CustomBackButton({
    super.key,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? CustomLileColor.cardBackground;
    final fg = iconColor ?? AppColors.iconColorSecondary;

    return Material(
      color: bg,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed ?? () => context.pop(),
        customBorder: const CircleBorder(),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          width: kBackButtonSize,
          height: kBackButtonSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: bg,
          ),
          child: Icon(
            Icons.arrow_back_ios_new,
            size: 16,
            color: fg,
          ),
        ),
      ),
    );
  }
}

class BackHeaderRow extends StatelessWidget {
  final Widget? trailing;
  final VoidCallback? onBackPressed;
  final EdgeInsetsGeometry padding;

  const BackHeaderRow({
    super.key,
    this.trailing,
    this.onBackPressed,
    this.padding = kBackButtonHeaderPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomBackButton(onPressed: onBackPressed),
          ?trailing,
        ],
      ),
    );
  }
}
