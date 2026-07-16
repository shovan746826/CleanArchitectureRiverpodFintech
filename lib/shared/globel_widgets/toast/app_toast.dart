import 'package:flutter/material.dart';

enum ToastType { success, error }

class AppToast {
  static void success(BuildContext context, String message) {
    _show(context, message, ToastType.success);
  }

  static void error(BuildContext context, String message) {
    _show(context, message, ToastType.error);
  }

  static void _show(BuildContext context, String message, ToastType type) {
    final overlay = Overlay.of(context);

    final isSuccess = type == ToastType.success;

    final entry = OverlayEntry(
      builder: (_) => Positioned(
        top: 55,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: AnimatedToast(
            message: message,
            icon: isSuccess ? Icons.check_circle : Icons.error_rounded,
            color: isSuccess ? const Color(0xff16A34A) : const Color(0xffDC2626),
            bgColor: isSuccess ? const Color(0xffECFDF5) : const Color(0xffFEF2F2),
          ),
        ),
      ),
    );

    overlay.insert(entry);

    Future.delayed(const Duration(seconds: 3), () {
      entry.remove();
    });
  }
}

class AnimatedToast extends StatefulWidget {
  final String message;
  final IconData icon;
  final Color color;
  final Color bgColor;

  const AnimatedToast({
    super.key,
    required this.message,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  @override
  State<AnimatedToast> createState() => _AnimatedToastState();
}

class _AnimatedToastState extends State<AnimatedToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> slide;
  late final Animation<double> opacity;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    slide = Tween<double>(begin: -20, end: 0).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
    );

    opacity = Tween<double>(begin: 0, end: 1).animate(controller);

    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: opacity,
      child: AnimatedBuilder(
        animation: slide,
        builder: (_, child) {
          return Transform.translate(
            offset: Offset(0, slide.value),
            child: child,
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: widget.bgColor,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: widget.color.withOpacity(.25)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(widget.icon, color: widget.color, size: 26),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.message,
                  style: TextStyle(
                    color: widget.color,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}