import 'package:flutter/material.dart';

class CommonRoundButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback onPressed;
  final double size;
  final Color backgroundColor;
  final EdgeInsetsGeometry padding;

  const CommonRoundButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 42,
    this.backgroundColor = Colors.white,
    this.padding = const EdgeInsets.all(0),
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          width: size,
          height: size,
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: icon,
        ),
      ),
    );
  }
}


