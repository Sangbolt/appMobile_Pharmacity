import 'package:dio/dio.dart';
import '../core/api_client.dart';
import '../models/product_models.dart';

class ProductService {
  final _client = ApiClient();

  Future<List<Category>> getCategories() async {
    final res = await _client.dio.get('/LoaiThuoc');
    final list = (res.data as List)
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }

  Future<List<Product>> getProducts({
    int? categoryId,
    String? sortBy,
    String? priceSort,
  }) async {
    final query = <String, dynamic>{};
    if (categoryId != null) query['maloai'] = categoryId;
    if (sortBy != null) query['sortBy'] = sortBy;
    if (priceSort != null) query['priceSort'] = priceSort;

    final res = await _client.dio.get(
      '/Thuoc',
      queryParameters: query.isEmpty ? null : query,
    );
    final list = (res.data as List)
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }
}
