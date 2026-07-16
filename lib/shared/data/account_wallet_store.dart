import 'package:flutter/foundation.dart';

/// One row in the account “Transactions” list (e.g. add-money).
@immutable
class WalletTransaction {
  const WalletTransaction({
    required this.title,
    required this.amountDisplay,
  });

  final String title;
  final String amountDisplay;
}

/// In-memory wallet until backend wiring. Notifies listeners on changes.
class AccountWalletStore extends ChangeNotifier {
  AccountWalletStore._();
  static final AccountWalletStore instance = AccountWalletStore._();

  /// Demo balance for account UI tests (under 10 EUR: can’t open another currency yet).
  final Map<int, double> _balanceByCurrencyId = {1: 9};

  /// Opened personal-account currency ids, in display order (Euro id = 1).
  final List<int> _activeCurrencyIds = [1];

  final List<WalletTransaction> _transactions = [];

  List<int> get activeCurrencyIds => List.unmodifiable(_activeCurrencyIds);

  List<WalletTransaction> get transactions => List.unmodifiable(_transactions);

  double balanceForCurrencyId(int currencyId) =>
      _balanceByCurrencyId[currencyId] ?? 0;

  bool hasCurrencyId(int currencyId) => _activeCurrencyIds.contains(currencyId);

  /// Opens another currency wallet card (e.g. after create-account flow).
  void addPersonalCurrencyAccount(int currencyId) {
    if (_activeCurrencyIds.contains(currencyId)) return;
    _activeCurrencyIds.add(currencyId);
    _balanceByCurrencyId[currencyId] = _balanceByCurrencyId[currencyId] ?? 0;
    notifyListeners();
  }

  /// First-time setup: keep only one selected personal currency account.
  void setOnlyPersonalCurrencyAccount(int currencyId) {
    _balanceByCurrencyId
      ..clear()
      ..[currencyId] = 0;
    _activeCurrencyIds
      ..clear()
      ..add(currencyId);
    notifyListeners();
  }

  void recordAddMoney(double amount, int currencyId) {
    _balanceByCurrencyId[currencyId] =
        (_balanceByCurrencyId[currencyId] ?? 0) + amount;
    _transactions.insert(
      0,
      WalletTransaction(
        title: 'Currency $currencyId',
        amountDisplay: amount.toStringAsFixed(2),
      ),
    );
    notifyListeners();
  }
}
