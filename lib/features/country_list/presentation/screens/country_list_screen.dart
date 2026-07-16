import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/country_list_provider.dart';
import '../states/country_list_state.dart';

class CountryListScreen extends ConsumerStatefulWidget {
  const CountryListScreen({super.key});

  @override
  ConsumerState<CountryListScreen> createState() => _CountryListScreenState();
}

class _CountryListScreenState extends ConsumerState<CountryListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(countryListControllerProvider.notifier).fetchCountries());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(countryListControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Country List')),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(CountryListState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: ${state.error}'),
            ElevatedButton(
              onPressed: () => ref.read(countryListControllerProvider.notifier).fetchCountries(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.data == null || state.data!.isEmpty) {
      return const Center(child: Text('No countries available'));
    }

    return ListView.builder(
      itemCount: state.data!.length,
      itemBuilder: (context, index) {
        final country = state.data![index];
        return ListTile(
          leading: CircleAvatar(
            child: Text(country.isoCode),
          ),
          title: Text(country.name),
          subtitle: Text('Calling Code: ${country.callingCode}'),
        );
      },
    );
  }
}
