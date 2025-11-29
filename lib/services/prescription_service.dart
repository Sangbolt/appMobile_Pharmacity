import 'dart:io';
import 'package:dio/dio.dart';
import '../core/api_client.dart';
import '../core/storage.dart';
import '../models/prescription_models.dart';

class PrescriptionService {
  final _client = ApiClient();
  final _storage = AppStorage();

  Future<List<PrescriptionSummary>> getMyPrescriptions() async {
    final makh = _storage.customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    final res = await _client.dio.get(
      '/DonThuoc/my',
      queryParameters: {'makh': makh},
    );

    final list = (res.data as List)
        .map((e) => PrescriptionSummary.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }

  Future<PrescriptionDetail> getDetail(int madonthuoc) async {
    final makh = _storage.customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    final res = await _client.dio.get(
      '/DonThuoc/$madonthuoc',
      queryParameters: {'makh': makh},
    );
    return PrescriptionDetail.fromJson(res.data as Map<String, dynamic>);
  }

  Future<PrescriptionSummary> uploadPrescription({
    required File imageFile,
    String? tenbacsi,
    String? benhvien,
    String? chuandoan,
    DateTime? ngaykethuoc,
  }) async {
    final makh = _storage.customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(imageFile.path),
      'tenbacsi': tenbacsi,
      'benhvien': benhvien,
      'chuandoan': chuandoan,
      'ngaykethuoc': ngaykethuoc?.toIso8601String(),
    });

    final res = await _client.dio.post(
      '/DonThuoc',
      queryParameters: {'makh': makh},
      data: formData,
    );

    return PrescriptionSummary.fromJson(res.data as Map<String, dynamic>);
  }
}
