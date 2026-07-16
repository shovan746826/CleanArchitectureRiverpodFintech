import '../../domain/entities/demo_entity.dart';

class DemoState {
  final bool isLoading;
  final DemoEntity? data;
  final String? error;

  const DemoState({
    this.isLoading = false,
    this.data,
    this.error,
  });

  DemoState copyWith({
    bool? isLoading,
    DemoEntity? data,
    String? error,
  }) {
    return DemoState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      error: error ?? this.error,
    );
  }
}
