import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/demo_provider.dart';

class DemoScreen extends ConsumerWidget {
  const DemoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final demoState = ref.watch(demoControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Demo Clean Architecture')),
      body: Center(
        child: demoState.isLoading
            ? const CircularProgressIndicator()
            : demoState.error != null
                ? Text('Error: ${demoState.error}')
                : demoState.data != null
                    ? Text('Data: ${demoState.data!.title}')
                    : const Text('Press button to fetch data'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(demoControllerProvider.notifier).fetchDemoData('123');
        },
        child: const Icon(Icons.download),
      ),
    );
  }
}
