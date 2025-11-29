import 'package:flutter/material.dart';
import '../../models/order_models.dart';
import '../../services/order_service.dart';
import 'order_detail_screen.dart';
import '../../utils/formatters.dart';


class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final _orderService = OrderService();
  bool _isLoading = true;
  List<OrderSummary> _orders = [];

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    setState(() => _isLoading = true);
    try {
      final list = await _orderService.getMyOrders();
      setState(() => _orders = list);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi tải đơn hàng: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đơn hàng của tôi')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: _loadOrders,
        child: _orders.isEmpty
            ?  ListView(
          children: [
            SizedBox(height: 100),
            Center(child: Text('Chưa có đơn hàng')),
          ],
        )
            : ListView.builder(
          itemCount: _orders.length,
          itemBuilder: (context, index) {
            final o = _orders[index];
            return ListTile(
              title: Text('Đơn #${o.madh}'),
              subtitle: Text(
                  '${o.trangthai} • ${o.ngaydat.toLocal().toString().substring(0, 16)}'),
              trailing: Text(
                formatCurrency(o.tongtien),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        OrderDetailScreen(orderId: o.madh),
                  ),
                );
                _loadOrders();
              },
            );
          },
        ),
      ),
    );
  }
}
