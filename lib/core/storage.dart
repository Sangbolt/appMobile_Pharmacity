import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static const _keyToken = 'auth_token';
  static const _keyCustomerId = 'customer_id';

  AppStorage._internal();
  static final AppStorage _instance = AppStorage._internal();
  factory AppStorage() => _instance;

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> saveAuth({required String token, required int customerId}) async {
    await _prefs?.setString(_keyToken, token);
    await _prefs?.setInt(_keyCustomerId, customerId);
  }

  String? get token => _prefs?.getString(_keyToken);
  int? get customerId => _prefs?.getInt(_keyCustomerId);

  Future<void> clearAuth() async {
    await _prefs?.remove(_keyToken);
    await _prefs?.remove(_keyCustomerId);
  }
}
