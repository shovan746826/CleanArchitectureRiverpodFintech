import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/widgets.dart';

/// Modal shown before confirming a transfer.
class TransferConfirmationModal extends StatefulWidget {
  final String recipientName;
  final String paymentMode;
  final String accountNumber;
  final String receiverAmount;
  final String receiverCurrency;
  final String fee;
  final String feeCurrency;
  final String payAmount;
  final String payCurrency;
  final VoidCallback? onSend;

  const TransferConfirmationModal({
    super.key,
    required this.recipientName,
    required this.paymentMode,
    required this.accountNumber,
    required this.receiverAmount,
    required this.receiverCurrency,
    required this.fee,
    required this.feeCurrency,
    required this.payAmount,
    required this.payCurrency,
    this.onSend,
  });

  @override
  State<TransferConfirmationModal> createState() =>
      _TransferConfirmationModalState();
}

class _TransferConfirmationModalState extends State<TransferConfirmationModal> {
  bool _useAvailableCredit = false;

  static const _labelW = 200.0;
  static const _labelStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.deactiveText,
  );
  static const _valueStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.activeText,
  );

  Widget _row(String label, Widget value) => Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: _labelW,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(label, style: _labelStyle), Text(':', style: _labelStyle)],
            ),
          ),
          const SizedBox(width: 4),
          Expanded(child: Align(alignment: Alignment.centerLeft, child: value)),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final rows = [
      _row('Name', Text(widget.recipientName, style: _valueStyle)),
      _row('Payment Mode', Text(widget.paymentMode, style: _valueStyle)),
      _row('Account Number', Text(widget.accountNumber, style: _valueStyle)),
      _row('Receiver Amount',
          Text('${widget.receiverAmount} ${widget.receiverCurrency}', style: _valueStyle)),
      _row('Fee', Text('${widget.fee} ${widget.feeCurrency}', style: _valueStyle)),
      _row(
        'Use Available Credit',
        Transform.translate(
          offset: const Offset(-8, 0),
          child: Checkbox(
            value: _useAvailableCredit,
            onChanged: (v) => setState(() => _useAvailableCredit = v ?? false),
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...rows.expand((r) => [r, const SizedBox(height: 16)]).take(rows.length * 2 - 1),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (_, c) => CustomPaint(
                size: Size(c.maxWidth, 1),
                painter: _DashedPainter(color: AppColors.dividerDashed),
              ),
            ),
            const SizedBox(height: 16),
            _row('Pay Amount', Text('${widget.payAmount} ${widget.payCurrency}', style: _valueStyle)),
            const SizedBox(height: 32),
            CommonButton(
              text: 'Send',
              onPressed: () {
                Navigator.of(context).pop();
                widget.onSend?.call();
              },
              width: double.infinity,
              height: 56,
              backgroundColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedPainter extends CustomPainter {
  final Color color;

  _DashedPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color..strokeWidth = 1..style = PaintingStyle.stroke;
    for (var x = 0.0; x < size.width; x += 12) {
      canvas.drawLine(Offset(x, 0), Offset((x + 6).clamp(0, size.width), 0), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
