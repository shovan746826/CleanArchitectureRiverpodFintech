import 'package:flutter/foundation.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/data/models/pending_received_money_request.dart';

/// In-memory queue of received requests in **Pending** until Accept/Reject on
/// [RequestSendResponseScreen]. Notifies listeners on changes.
class ReceivedMoneyPendingRequestsStore extends ChangeNotifier {
  ReceivedMoneyPendingRequestsStore._();
  static final ReceivedMoneyPendingRequestsStore instance =
      ReceivedMoneyPendingRequestsStore._();

  final List<PendingReceivedMoneyRequest> _items = [];

  List<PendingReceivedMoneyRequest> get items => List.unmodifiable(_items);

  void add(PendingReceivedMoneyRequest request) {
    _items.insert(0, request);
    notifyListeners();
  }

  void removeById(String id) {
    final before = _items.length;
    _items.removeWhere((e) => e.id == id);
    if (_items.length != before) notifyListeners();
  }
}
