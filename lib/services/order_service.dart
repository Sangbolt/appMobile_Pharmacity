import 'package:dio/dio.dart';
import '../core/api_client.dart';
import '../core/storage.dart';
import '../models/order_models.dart';
import '../services/cart_service.dart';
import '../models/cart_models.dart';

class OrderService {
  final _client = ApiClient();
  final _storage = AppStorage();

  Future<List<OrderSummary>> getMyOrders() async {
    final makh = _storage.customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    final res = await _client.dio.get(
      '/DonHang/my',
      queryParameters: {'makh': makh},
    );

    final list = (res.data as List)
        .map((e) => OrderSummary.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }

  Future<OrderDetail> getOrderDetail(int madh) async {
    final makh = _storage.customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    final res = await _client.dio.get(
      '/DonHang/$madh',
      queryParameters: {'makh': makh},
    );
    return OrderDetail.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> cancelOrder(int madh) async {
    final makh = _storage.customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    await _client.dio.put(
      '/DonHang/$madh/cancel',
      queryParameters: {'makh': makh},
    );
  }

  /// Tạo đơn hàng từ giỏ
  /// (backend có thể nhận thêm maVoucher, phuongThucThanhToan nếu bạn muốn)
  Future<OrderDetail> createOrder({
    int? voucherId,
    String? address,
    String? phone,
    String? paymentMethod,
  }) async {
    final makh = _storage.customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    final cartItems = CartService().items;
    if (cartItems.isEmpty) {
      throw Exception('Giỏ hàng trống');
    }

    final body = {
      'items': cartItems
          .map((CartItem ci) => {
        'mathuoc': ci.product.mathuoc,
        'soLuong': ci.quantity,
      })
          .toList(),
      if (voucherId != null) 'maVoucher': voucherId,
      if (address != null && address.isNotEmpty) 'diaChiGiaoHang': address,
      if (phone != null && phone.isNotEmpty) 'sdtNhanHang': phone,
      if (paymentMethod != null && paymentMethod.isNotEmpty)
        'phuongThucThanhToan': paymentMethod,
    };

    final res = await _client.dio.post(
      '/DonHang',
      queryParameters: {'makh': makh},
      data: body,
    );

    CartService().clear();

    return OrderDetail.fromJson(res.data as Map<String, dynamic>);
  }
}
