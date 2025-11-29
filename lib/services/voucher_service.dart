import '../core/api_client.dart';
import '../core/storage.dart';
import '../models/voucher_models.dart';

class VoucherService {
  final _client = ApiClient();
  final _storage = AppStorage();

  Future<List<Voucher>> getActive() async {
    final makh = _storage.customerId;
    final res = await _client.dio.get(
      '/Voucher/active',
      queryParameters: {'makh': makh},
    );
    final list = res.data as List<dynamic>;
    return list.map((e) => Voucher.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<double> previewDiscount({
    required int voucherId,
    required double subTotal,
  }) async {
    final makh = _storage.customerId;
    final res = await _client.dio.post(
      '/Voucher/preview',
      data: {
        'makh': makh,
        'mavoucher': voucherId,
        'tongTien': subTotal,
      },
    );
    // ví dụ backend trả { "discount": 15000.0 }
    return (res.data['discount'] as num).toDouble();
  }
}
