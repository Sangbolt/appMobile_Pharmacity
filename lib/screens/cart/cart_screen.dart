import 'package:flutter/material.dart';
import '../../utils/formatters.dart';
import '../../models/cart_models.dart';
import '../../services/cart_service.dart';
import '../../services/order_service.dart';
import '../orders/order_detail_screen.dart';
import '../payment/payment_qr_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _cart = CartService();
  final _orderService = OrderService();

  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _isPlacing = false;
  String _paymentMethod = 'COD'; // COD | QR

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (_cart.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Giỏ hàng trống')),
      );
      return;
    }

    setState(() => _isPlacing = true);
    try {
      final detail = await _orderService.createOrder(
        address: _addressController.text.trim().isEmpty
            ? null
            : _addressController.text.trim(),
        phone: _phoneController.text.trim().isEmpty
            ? null
            : _phoneController.text.trim(),
        paymentMethod: _paymentMethod,
      );

      if (!mounted) return;

      if (_paymentMethod == 'QR') {
        // hiển thị màn hình QR ZaloPay tĩnh cho đơn này
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => PaymentQrScreen(
              orderId: detail.madh,
              amount: detail.tongtien,
            ),
          ),
        );
      } else {
        // COD: chuyển thẳng sang chi tiết đơn
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => OrderDetailScreen(orderId: detail.madh),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đặt hàng thất bại: $e')),
      );
    } finally {
      if (mounted) setState(() => _isPlacing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Giỏ hàng')),
      body: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder<List<CartItem>>(
              valueListenable: _cart.itemsNotifier,
              builder: (context, items, _) {
                if (items.isEmpty) {
                  return const Center(child: Text('Giỏ hàng trống'));
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final ci = items[index];
                    return ListTile(
                      leading: const Icon(Icons.medication_outlined),
                      title: Text(ci.product.tenthuoc ?? 'Thuốc'),
                      subtitle: Text(
                        '${ci.product.giaban.toStringAsFixed(0)} đ • SL: ${ci.quantity}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () =>
                                _cart.changeQuantity(ci.product, -1),
                          ),
                          Text('${ci.quantity}'),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () =>
                                _cart.changeQuantity(ci.product, 1),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Phương thức thanh toán',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                RadioListTile<String>(
                  value: 'COD',
                  groupValue: _paymentMethod,
                  title: const Text('Thanh toán khi nhận hàng (COD)'),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => _paymentMethod = v);
                  },
                ),
                RadioListTile<String>(
                  value: 'QR',
                  groupValue: _paymentMethod,
                  title: const Text('Chuyển khoản qua ZaloPay (quét QR)'),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => _paymentMethod = v);
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Tạm tính'),
                    ValueListenableBuilder<List<CartItem>>(
                      valueListenable: _cart.itemsNotifier,
                      builder: (context, items, _) {
                        final total = _cart.subtotal;
                        return Text(
                          formatCurrency(total),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Địa chỉ nhận hàng (tuỳ chọn)',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'SĐT nhận hàng (tuỳ chọn)',
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isPlacing ? null : _placeOrder,
                    child: _isPlacing
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : const Text('Đặt hàng'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
