import 'package:flutter/foundation.dart';

/// A money request the user moved to **Pending** (snackbar timer or Pending tap).
@immutable
class PendingReceivedMoneyRequest {
  const PendingReceivedMoneyRequest({
    required this.id,
    required this.requesterName,
    required this.amountEur,
    required this.requesterPhone,
  });

  final String id;
  final String requesterName;
  final double amountEur;
  final String requesterPhone;
}
