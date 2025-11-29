import 'package:dio/dio.dart';
import '../core/api_client.dart';
import '../core/storage.dart';
import '../models/auth_models.dart';

class AuthService {
  final _client = ApiClient();
  final _storage = AppStorage();

  Future<LoginResponse> login(String phone, String password) async {
    final response = await _client.dio.post(
      '/Auth/login',
      data: {
        'sdt': phone,
        'matKhau': password,
      },
    );

    final data = response.data as Map<String, dynamic>;
    final loginRes = LoginResponse.fromJson(data);

    // Lưu token + makh
    await _storage.saveAuth(
      token: loginRes.token,
      customerId: loginRes.user.makh,
    );
    _client.setToken(loginRes.token);

    return loginRes;
  }

  Future<Customer> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    final res = await _client.dio.post(
      '/Auth/register',
      data: {
        'hoTen': name,
        'sdt': phone,
        'matKhau': password,
      },
    );

    final data = res.data as Map<String, dynamic>;
    return Customer.fromJson(data);
  }

  Future<Customer> getProfile() async {
    final makh = AppStorage().customerId;
    if (makh == null) {
      throw Exception('Chưa đăng nhập');
    }

    final res = await _client.dio.get(
      '/Auth/me',
      queryParameters: {'makh': makh},
    );
    return Customer.fromJson(res.data as Map<String, dynamic>);
  }

  Future<Customer> updateProfile({
    String? name,
    String? email,
    String? address,
  }) async {
    final makh = AppStorage().customerId;
    if (makh == null) throw Exception('Chưa đăng nhập');

    final res = await _client.dio.put(
      '/Auth/me',
      queryParameters: {'makh': makh},
      data: {
        'hoten': name,
        'email': email,
        'diachi': address,
      },
    );

    return Customer.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> logout() async {
    await _storage.clearAuth();
    _client.setToken(null);
  }
}
