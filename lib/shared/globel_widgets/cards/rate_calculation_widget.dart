import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/data/models/currency_model.dart';

/// Exchange math using a EUR pivot: map values are units of each currency per 1 EUR.
class RateCalculator {
  RateCalculator._();

  static double? _unitsPerEur(String code, Map<String, double> unitsPerEurByCode) {
    return unitsPerEurByCode[code.toUpperCase()];
  }

  /// Converts [amount] of [fromCode] into [toCode].
  static double convert({
    required double amount,
    required String fromCode,
    required String toCode,
    required Map<String, double> unitsPerEurByCode,
  }) {
    final from = fromCode.toUpperCase();
    final to = toCode.toUpperCase();
    if (from == to) return amount;

    final uFrom = _unitsPerEur(from, unitsPerEurByCode);
    final uTo = _unitsPerEur(to, unitsPerEurByCode);
    if (uFrom == null || uTo == null || uFrom == 0) return amount;

    return amount * (uTo / uFrom);
  }

  /// Units of [toCode] per 1 unit of [fromCode] (for “1 A = x B”).
  static double? crossRate({
    required String fromCode,
    required String toCode,
    required Map<String, double> unitsPerEurByCode,
  }) {
    final from = fromCode.toUpperCase();
    final to = toCode.toUpperCase();
    if (from == to) return 1.0;

    final uFrom = _unitsPerEur(from, unitsPerEurByCode);
    final uTo = _unitsPerEur(to, unitsPerEurByCode);
    if (uFrom == null || uTo == null || uFrom == 0) return null;

    return uTo / uFrom;
  }

  /// e.g. `1 EUR = 1.47 CAD`, or `--` when quotes are missing.
  static String rateLine({
    required String fromCode,
    required String toCode,
    required Map<String, double> unitsPerEurByCode,
  }) {
    final rate = crossRate(
      fromCode: fromCode,
      toCode: toCode,
      unitsPerEurByCode: unitsPerEurByCode,
    );
    if (rate == null) {
      return '1 ${fromCode.toUpperCase()} = -- ${toCode.toUpperCase()}';
    }
    return '1 ${fromCode.toUpperCase()} = ${_formatRate(rate)} ${toCode.toUpperCase()}';
  }

  static String _formatRate(double r) => r.toStringAsFixed(2);
}

/// Whole-string money input: digits, one optional `.`, up to two fraction digits.
class MoneyDecimalTextInputFormatter extends TextInputFormatter {
  const MoneyDecimalTextInputFormatter();

  static final RegExp _pattern = RegExp(r'^\d*\.?\d{0,2}$');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final t = newValue.text;
    if (t.isEmpty) return newValue;
    if (_pattern.hasMatch(t)) return newValue;
    return oldValue;
  }
}

class RateCalculationWidget extends StatelessWidget {
  final String _displayRateText;
  final TextStyle? textStyle;
  final double lineHeight;
  final Color lineColor;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;
  final double borderRadius;

  /// Pass [rateText] **or** ([fromCode], [toCode], [unitsPerEurByCode]).
  RateCalculationWidget({
    super.key,
    String? rateText,
    String? fromCode,
    String? toCode,
    Map<String, double>? unitsPerEurByCode,
    required this.textStyle,
    required this.lineHeight,
    required this.lineColor,
    required this.padding,
    required this.backgroundColor,
    required this.borderRadius,
  })  : assert(
          rateText != null ||
              (fromCode != null && toCode != null && unitsPerEurByCode != null),
        ),
        _displayRateText = rateText ??
            RateCalculator.rateLine(
              fromCode: fromCode!,
              toCode: toCode!,
              unitsPerEurByCode: unitsPerEurByCode!,
            );

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: Container(
              height: lineHeight,
              color: lineColor,
            ),
          ),
        ),
        Container(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Text(
            _displayRateText,
            style: textStyle,
          ),
        ),
      ],
    );
  }
}

class RecipientBonusTextWidget extends StatelessWidget {
  final String labelText;
  final String bonusText;
  final TextStyle? labelStyle;
  final TextStyle? bonusStyle;
  final double spacing;

  const RecipientBonusTextWidget({
    super.key,
    this.labelText = 'Recipient Gets',
    this.bonusText = '+2.5%',
    this.labelStyle,
    this.bonusStyle,
    this.spacing = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          labelText,
          style: labelStyle,
        ),
        SizedBox(width: spacing),
        Text(
          bonusText,
          style: bonusStyle,
        ),
      ],
    );
  }
}

/// Currency dropdown using [CurrencyModel.transferCurrencies].
/// Uses overlay for options, pill-style trigger with flag + code + chevron.

class CurrencyDropdown extends StatefulWidget {
  final CurrencyModel value;
  final ValueChanged<CurrencyModel?> onChanged;
  final double Function(double) scale;
  final double Function(double) scaleVertical;
  final double? width;

  /// When set, that currency code is omitted from the menu (e.g. fixed wallet source on Move Money).
  final String? omitCode;

  const CurrencyDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    required this.scale,
    required this.scaleVertical,
    this.width,
    this.omitCode,
  });

  @override
  State<CurrencyDropdown> createState() => _CurrencyDropdownState();
}

class _CurrencyDropdownState extends State<CurrencyDropdown> {
  final LayerLink _link = LayerLink();
  OverlayEntry? _overlay;

  void _removeOverlay() {
    _overlay?.remove();
    _overlay = null;
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  void _showMenu(RenderBox box, Size size) {
    _removeOverlay();
    final pillH = widget.scaleVertical(40);
    _overlay = OverlayEntry(
      builder: (_) => Positioned.fill(
        child: Stack(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _removeOverlay,
              child: const SizedBox.expand(),
            ),
            CompositedTransformFollower(
              link: _link,
              showWhenUnlinked: false,
              offset: Offset(0, pillH),
              child: Material(
                color: Colors.transparent,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final c in CurrencyModel.transferCurrencies)
                      if (c.code != widget.value.code &&
                          (widget.omitCode == null ||
                              c.code.toUpperCase() !=
                                  widget.omitCode!.toUpperCase()))
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            _removeOverlay();
                            widget.onChanged(c);
                          },
                          child: _CurrencyPill(
                            theme: Theme.of(context),
                            scale: widget.scale,
                            scaleVertical: widget.scaleVertical,
                            currency: c,
                            showChevron: false,
                            width: size.width,
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
    Overlay.of(context, rootOverlay: true).insert(_overlay!);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Builder(
      builder: (ctx) => CompositedTransformTarget(
        link: _link,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            final rb = ctx.findRenderObject() as RenderBox?;
            if (rb == null || !rb.hasSize) return;
            _showMenu(rb, rb.size);
          },
          child: SizedBox(
            width: widget.width ?? widget.scale(112),
            child: _CurrencyPill(
              theme: theme,
              scale: widget.scale,
              scaleVertical: widget.scaleVertical,
              currency: widget.value,
              showChevron: true,
            ),
          ),
        ),
      ),
    );
  }
}

class _CurrencyPill extends StatelessWidget {
  final ThemeData theme;
  final double Function(double) scale;
  final double Function(double) scaleVertical;
  final CurrencyModel currency;
  final bool showChevron;
  final double? width;

  const _CurrencyPill({
    required this.theme,
    required this.scale,
    required this.scaleVertical,
    required this.currency,
    this.showChevron = false,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final pillH = scaleVertical(40);
    return Container(
      width: width,
      height: pillH,
      padding: EdgeInsets.symmetric(horizontal: scale(12)),
      decoration: BoxDecoration(
        color: AppColors.onboardingBackgroundColor,
        borderRadius: BorderRadius.circular(pillH / 2),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.55),
          width: scale(1),
        ),
      ),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox(
              width: scale(24),
              height: scale(24),
              child: currency.flagPath != null
                  ? SvgPicture.asset(currency.flagPath!, fit: BoxFit.cover)
                  : Center(
                      child: Text(
                        currency.code.substring(0, 1),
                        style: TextStyle(fontSize: scale(12)),
                      ),
                    ),
            ),
          ),
          SizedBox(width: scale(10)),
          Expanded(
            child: Text(
              currency.code,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.activeText,
                fontSize: scale(13),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (showChevron)
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: scale(20),
              color: AppColors.activeText,
            ),
        ],
      ),
    );
  }
}

/// Layout preset for [RateExchangeAmountCard] (spacing and label colors).
enum RateExchangeLayout { home, transfer }

/// Send / receive amounts, live cross-rate line, and currency pickers.
///
/// Pass [unitsPerEurByCode] from your API (same shape as demo: code → units of that
/// currency per 1 EUR). Amounts stay in sync when either field or currency changes.
class RateExchangeAmountCard extends StatefulWidget {
  const RateExchangeAmountCard({
    super.key,
    required this.unitsPerEurByCode,
    required this.cardWidth,
    required this.fieldWidth,
    required this.scale,
    required this.scaleVertical,
    this.layout = RateExchangeLayout.home,
    this.initialSendCurrency,
    this.initialReceiveCurrency,
  });

  /// Upper-case currency code → units of that currency per 1 EUR.
  final Map<String, double> unitsPerEurByCode;

  final double cardWidth;
  final double fieldWidth;
  final double Function(double) scale;
  final double Function(double) scaleVertical;
  final RateExchangeLayout layout;
  final CurrencyModel? initialSendCurrency;
  final CurrencyModel? initialReceiveCurrency;

  @override
  State<RateExchangeAmountCard> createState() => RateExchangeAmountCardState();
}

class RateExchangeAmountCardState extends State<RateExchangeAmountCard> {
  static const MoneyDecimalTextInputFormatter _moneyFormatter =
      MoneyDecimalTextInputFormatter();

  late CurrencyModel _sendSelected;
  late CurrencyModel _receiveSelected;

  final TextEditingController _sendController =
      TextEditingController(text: '100.00');
  final TextEditingController _receiveController =
      TextEditingController(text: '0.00');

  bool _syncingAmounts = false;

  String get sendAmountText => _sendController.text;

  String get receiveAmountText => _receiveController.text;

  CurrencyModel get sendCurrency => _sendSelected;

  CurrencyModel get receiveCurrency => _receiveSelected;

  @override
  void initState() {
    super.initState();
    _sendSelected = widget.initialSendCurrency ??
        CurrencyModel.transferCurrencies
            .firstWhere((c) => c.code == 'EUR', orElse: () => CurrencyModel.transferCurrencies.first);
    _receiveSelected = widget.initialReceiveCurrency ??
        CurrencyModel.transferCurrencies
            .firstWhere((c) => c.code == 'CAD', orElse: () => CurrencyModel.transferCurrencies.first);
    _syncReceiveFromSend();
  }

  @override
  void didUpdateWidget(covariant RateExchangeAmountCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.unitsPerEurByCode, widget.unitsPerEurByCode)) {
      _syncReceiveFromSend();
    }
  }

  @override
  void dispose() {
    _sendController.dispose();
    _receiveController.dispose();
    super.dispose();
  }

  void _syncReceiveFromSend() {
    if (_syncingAmounts) return;
    _syncingAmounts = true;
    try {
      final send = double.tryParse(_sendController.text) ?? 0;
      final converted = RateCalculator.convert(
        amount: send,
        fromCode: _sendSelected.code,
        toCode: _receiveSelected.code,
        unitsPerEurByCode: widget.unitsPerEurByCode,
      );
      _receiveController.text = converted.toStringAsFixed(2);
    } finally {
      _syncingAmounts = false;
    }
  }

  void _syncSendFromReceive() {
    if (_syncingAmounts) return;
    _syncingAmounts = true;
    try {
      final receive = double.tryParse(_receiveController.text) ?? 0;
      final converted = RateCalculator.convert(
        amount: receive,
        fromCode: _receiveSelected.code,
        toCode: _sendSelected.code,
        unitsPerEurByCode: widget.unitsPerEurByCode,
      );
      _sendController.text = converted.toStringAsFixed(2);
    } finally {
      _syncingAmounts = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = widget.scale;
    final sv = widget.scaleVertical;

    late final double padL;
    late final double padT;
    late final double padR;
    late final double padB;
    late final double rateH;
    late final double gapSendToRate;
    late final double gapRateToRecv;
    late final double sendLabelToField;
    late final double recvLabelToField;
    late final double dropdownTopPad;
    late final Color labelColor;

    switch (widget.layout) {
      case RateExchangeLayout.home:
        padL = s(16);
        padT = sv(24);
        padR = s(16);
        padB = sv(24);
        rateH = sv(34);
        gapSendToRate = sv(12);
        gapRateToRecv = sv(12);
        sendLabelToField = sv(16);
        recvLabelToField = sv(10);
        dropdownTopPad = sv(16);
        labelColor = AppColors.iconColorSecondary;
        break;
      case RateExchangeLayout.transfer:
        padL = s(14);
        padT = sv(18);
        padR = s(14);
        padB = sv(18);
        rateH = sv(30);
        gapSendToRate = sv(10);
        gapRateToRecv = sv(10);
        sendLabelToField = sv(12);
        recvLabelToField = sv(8);
        dropdownTopPad = sv(12);
        labelColor = AppColors.deactiveText;
        break;
    }

    final labelStyle = theme.textTheme.bodySmall?.copyWith(
      color: labelColor,
      fontSize: s(12),
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    );
    final amountStyle = theme.textTheme.displaySmall?.copyWith(
      color: AppColors.activeText,
      fontSize: s(30),
      fontWeight: FontWeight.w900,
    );
    const amountDecoration = InputDecoration(
      border: InputBorder.none,
      isDense: true,
      contentPadding: EdgeInsets.zero,
    );

    return Container(
      width: widget.cardWidth,
      padding: EdgeInsets.fromLTRB(padL, padT, padR, padB),
      decoration: BoxDecoration(
        color: AppColors.onboardingBackgroundColor,
        borderRadius: BorderRadius.circular(s(10)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('You Send', style: labelStyle),
                    SizedBox(height: sendLabelToField),
                    SizedBox(
                      width: widget.fieldWidth,
                      child: TextField(
                        controller: _sendController,
                        onChanged: (_) => _syncReceiveFromSend(),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: const [_moneyFormatter],
                        style: amountStyle,
                        decoration: amountDecoration,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: dropdownTopPad),
                child: SizedBox(
                  width: s(112),
                  child: CurrencyDropdown(
                    value: _sendSelected,
                    onChanged: (v) {
                      if (v != null) {
                        setState(() => _sendSelected = v);
                        _syncReceiveFromSend();
                      }
                    },
                    scale: s,
                    scaleVertical: sv,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: gapSendToRate),
          SizedBox(
            height: rateH,
            width: double.infinity,
            child: RateCalculationWidget(
              fromCode: _sendSelected.code,
              toCode: _receiveSelected.code,
              unitsPerEurByCode: widget.unitsPerEurByCode,
              textStyle: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.activeText,
                fontSize: s(12),
                fontWeight: FontWeight.w800,
              ),
              lineHeight: sv(1.2),
              lineColor: AppColors.borderColor,
              padding: EdgeInsets.symmetric(
                horizontal: s(14),
                vertical: sv(6),
              ),
              backgroundColor: AppColors.primaryLight,
              borderRadius: s(20),
            ),
          ),
          SizedBox(height: gapRateToRecv),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Recipient Gets', style: labelStyle),
                    SizedBox(height: recvLabelToField),
                    SizedBox(
                      width: widget.fieldWidth,
                      child: TextField(
                        controller: _receiveController,
                        onChanged: (_) => _syncSendFromReceive(),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: const [_moneyFormatter],
                        style: amountStyle,
                        decoration: amountDecoration,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: dropdownTopPad),
                child: SizedBox(
                  width: s(112),
                  child: CurrencyDropdown(
                    value: _receiveSelected,
                    onChanged: (v) {
                      if (v != null) {
                        setState(() => _receiveSelected = v);
                        _syncReceiveFromSend();
                      }
                    },
                    scale: s,
                    scaleVertical: sv,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
