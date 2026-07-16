import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../enums/enum_data.dart';
import 'network_service.dart';

final networkServiceProvider = Provider<NetworkService>((ref) {
  final service = NetworkService();

  ref.onDispose(service.dispose);

  return service;
});

final networkStatusProvider = StreamProvider<NetworkStatus>((ref) async* {
  final service = ref.watch(networkServiceProvider);

  await service.initialize();

  /// Initial value must be sent to UI
  yield service.currentStatus;

  /// Then listen realtime updates
  yield* service.stream;
});