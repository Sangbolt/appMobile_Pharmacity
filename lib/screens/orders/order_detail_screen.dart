import 'package:flutter/material.dart';
import '../../models/order_models.dart';
import '../../services/order_service.dart';
import '../../utils/formatters.dart';


class OrderDetailScreen extends StatefulWidget {
  final int orderId;

  const OrderDetailScreen({super.key, required this.orderId});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  final _orderService = OrderService();
  bool _isLoading = true;
  OrderDetail? _order;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    setState(() => _isLoading = true);
    try {
      final detail = await _orderService.getOrderDetail(widget.orderId);
      setState(() => _order = detail);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi tải chi tiết đơn: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _cancelOrder() async {
    if (_order == null) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Huỷ đơn hàng'),
        content:
        const Text('Bạn chắc chắn muốn huỷ đơn này? Hành động không thể hoàn tác.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Không'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Huỷ đơn'),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    try {
      await _orderService.cancelOrder(widget.orderId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Huỷ đơn thành công')),
      );
      _loadDetail();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Huỷ đơn thất bại: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = _order;

    return Scaffold(
      appBar: AppBar(title: Text('Đơn #${widget.orderId}')),
      body: _isLoading || order == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          ListTile(
            title: Text(order.trangthai),
            subtitle: Text(
                'Ngày đặt: ${order.ngaydat.toLocal().toString().substring(0, 16)}'),
            trailing:
            Text(formatCurrency(order.tongtien),),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: order.items.length,
              itemBuilder: (context, index) {
                final item = order.items[index];
                return ListTile(
                  title: Text(item.tenthuoc),
                  subtitle:
                  Text('SL: ${item.soLuong} • ${formatCurrency(item.donGia)} đ'),
                  trailing: Text(
                    formatCurrency(item.thanhTien),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          ),
          if (order.trangthai == 'Đang xử lý')
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _cancelOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                  child: const Text('Huỷ đơn'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
