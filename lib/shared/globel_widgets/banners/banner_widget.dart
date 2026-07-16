import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/constants.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/widgets.dart';

typedef BannerSlideBuilder = Widget Function(
    BuildContext context, int index, BoxConstraints constraints);

class BannerWidget extends StatefulWidget {
  final PageController pageController;
  final List<String> imageAssets;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;
  final double dotSize;
  final BannerSlideBuilder? slideBuilder;

  const BannerWidget({
    super.key,
    required this.pageController,
    required this.imageAssets,
    required this.currentIndex,
    required this.onPageChanged,
    this.dotSize = 10,
    this.slideBuilder,
  });

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  Timer? _autoSlideTimer;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    super.dispose();
  }

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();
    if (widget.imageAssets.isEmpty) return;

    _autoSlideTimer = Timer.periodic(AppDurations.autoSlideInterval, (timer) {
      if (!mounted || !widget.pageController.hasClients) return;

      final itemCount = widget.imageAssets.length;
      if (itemCount <= 1) return;

      final next =
          widget.currentIndex < itemCount - 1 ? widget.currentIndex + 1 : 0;

      widget.pageController.animateToPage(
        next,
        duration: AppDurations.animationSlow,
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void didUpdateWidget(covariant BannerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageAssets.length != widget.imageAssets.length) {
      _startAutoSlide();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: PageView.builder(
              controller: widget.pageController,
              onPageChanged: widget.onPageChanged,
              itemCount: widget.imageAssets.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    if (widget.slideBuilder != null) {
                      return widget.slideBuilder!(context, index, constraints);
                    }

                    return SvgPicture.asset(
                      widget.imageAssets[index],
                      width: constraints.maxWidth,
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.topCenter,
                    );
                  },
                );
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
          child: DotIndicatorWidget(
            currentIndex: widget.currentIndex,
            itemCount: widget.imageAssets.length,
            size: widget.dotSize,
          ),
        ),
      ],
    );
  }
}
