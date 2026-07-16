import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

import '../../enums/enum_data.dart';

class NetworkService {
  NetworkService();

  final Connectivity _connectivity = Connectivity();

  final StreamController<NetworkStatus> _controller =
      StreamController<NetworkStatus>.broadcast();

  Stream<NetworkStatus> get stream => _controller.stream;

  NetworkStatus _currentStatus = NetworkStatus.connected;

  NetworkStatus get currentStatus => _currentStatus;

  StreamSubscription<dynamic>? _subscription;
  Timer? _debounce;

  bool _initialized = false;
  bool _disposed = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    await _checkNetwork(forceEmit: true);

    _subscription = _connectivity.onConnectivityChanged
        .cast<dynamic>()
        .listen((_) {
      _debounce?.cancel();

      _debounce = Timer(const Duration(milliseconds: 600), () {
        _checkNetwork();
      });
    });
  }

  Future<void> _checkNetwork({bool forceEmit = false}) async {
    final connectivityResult = await _connectivity.checkConnectivity();

    final hasConnection = _hasConnection(connectivityResult);

    if (!hasConnection) {
      _emit(NetworkStatus.disconnected, forceEmit: forceEmit);
      return;
    }

    final hasInternet = await _hasRealInternet();

    _emit(
      hasInternet ? NetworkStatus.connected : NetworkStatus.disconnected,
      forceEmit: forceEmit,
    );
  }

  bool _hasConnection(Object? result) {
    /// Latest connectivity_plus returns List<ConnectivityResult>
    if (result is List<ConnectivityResult>) {
      return result.any((item) => item != ConnectivityResult.none);
    }

    /// Older connectivity_plus returns ConnectivityResult
    if (result is ConnectivityResult) {
      return result != ConnectivityResult.none;
    }

    return false;
  }

  Future<bool> _hasRealInternet() async {
    HttpClient? client;

    try {
      client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 3);

      final request = await client
          .getUrl(Uri.parse('https://clients3.google.com/generate_204'))
          .timeout(const Duration(seconds: 3));

      final response = await request.close().timeout(
            const Duration(seconds: 3),
          );

      return response.statusCode == 204 ||
          (response.statusCode >= 200 && response.statusCode < 400);
    } catch (_) {
      return false;
    } finally {
      client?.close(force: true);
    }
  }

  void _emit(
    NetworkStatus status, {
    bool forceEmit = false,
  }) {
    if (_disposed || _controller.isClosed) return;

    if (!forceEmit && _currentStatus == status) return;

    _currentStatus = status;
    _controller.add(status);
  }

  void dispose() {
    _disposed = true;
    _debounce?.cancel();
    _subscription?.cancel();

    if (!_controller.isClosed) {
      _controller.close();
    }
  }
}