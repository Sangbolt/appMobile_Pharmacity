import 'package:flutter/material.dart';
import '../../utils/formatters.dart';

class PaymentQrScreen extends StatelessWidget {
  final int orderId;
  final double amount;

  const PaymentQrScreen({
    super.key,
    required this.orderId,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Thanh toán qua ZaloPay')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Quét mã QR để thanh toán cho đơn #$orderId',
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Số tiền: ${formatCurrency(amount)}',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            // BOX QR CỐ ĐỊNH, ẢNH VỪA KHÍT
            Expanded(
              child: Center(
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 10,
                        offset: Offset(0, 4),
                        color: Colors.black26,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/image/QR.jpg',
                      fit: BoxFit.contain, // QR vừa khít trong khung, không bị méo
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Sau khi chuyển khoản, vui lòng chờ nhân viên xác nhận và xử lý đơn hàng của bạn.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
