import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../states/demo_state.dart';
import '../providers/demo_provider.dart';

class DemoController extends Notifier<DemoState> {
  @override
  DemoState build() {
    return const DemoState();
  }

  Future<void> fetchDemoData(String id) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await ref.read(getDemoDataUseCaseProvider)(id);

    result.fold(
      (error) => state = state.copyWith(isLoading: false, error: error),
      (data) => state = state.copyWith(isLoading: false, data: data),
    );
  }
}
