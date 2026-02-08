import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthStorage {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'access_token';

  static Future<String?> getToken() => _storage.read(key: _tokenKey);

  static Future<bool> isLoggedIn() async {
    final t = await getToken();
    return t != null && t.trim().isNotEmpty;
  }

  static Future<void> saveToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  static Future<void> logout() => _storage.delete(key: _tokenKey);
}
