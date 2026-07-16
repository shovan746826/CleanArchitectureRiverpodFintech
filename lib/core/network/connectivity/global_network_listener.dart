import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../enums/enum_data.dart';
import 'network_provider.dart';

class GlobalNetworkListener extends ConsumerWidget {
  const GlobalNetworkListener({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDisconnected = ref.watch(
      networkStatusProvider.select(
        (value) => value.maybeWhen(
          data: (status) => status == NetworkStatus.disconnected,
          orElse: () => false,
        ),
      ),
    );

    return Stack(
      children: [
        child,

        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, animation) {
                final slideAnimation = Tween<Offset>(
                  begin: const Offset(0, -1),
                  end: Offset.zero,
                ).animate(animation);

                return SlideTransition(
                  position: slideAnimation,
                  child: child,
                );
              },
              child: isDisconnected
                  ? const _NoInternetBanner(
                      key: ValueKey('no_internet_banner'),
                    )
                  : const SizedBox.shrink(
                      key: ValueKey('empty_banner'),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NoInternetBanner extends StatelessWidget {
  const _NoInternetBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      color: Colors.red,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        child: const Row(
          children: [
            Icon(
              Icons.wifi_off,
              color: Colors.white,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'No Internet Connection',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}