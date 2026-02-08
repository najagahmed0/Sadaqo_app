import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiResult<T> {
  final bool ok;
  final T? data;
  final String? error;

  const ApiResult._({required this.ok, this.data, this.error});

  factory ApiResult.success(T data) => ApiResult._(ok: true, data: data);
  factory ApiResult.fail(String message) => ApiResult._(ok: false, error: message);
}

class ApiService {
  /// Android emulator -> your PC localhost (FastAPI at 127.0.0.1:8000)
  static const String baseUrl = 'http://10.0.2.2:8000';
  static const Duration _timeout = Duration(seconds: 20);

  static const String _tokenKey = 'auth_token';

  // --------------------
  // Token (SharedPreferences)
  // --------------------
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  static Map<String, String> _jsonHeaders() => {
        'Content-Type': 'application/json',
      };

  static Future<Map<String, String>> _authHeaders() async {
    final headers = _jsonHeaders();
    final token = await getToken();
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // --------------------
  // REGISTER
  // Swagger expects: full_name, email, password
  // --------------------
  static Future<ApiResult<void>> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/auth/register');

      final res = await http
          .post(
            uri,
            headers: _jsonHeaders(),
            body: jsonEncode({
              'full_name': fullName.trim(),
              'email': email.trim(),
              'password': password,
            }),
          )
          .timeout(_timeout);

      final parsed = _tryDecodeJson(res.body);

      if (res.statusCode == 200 || res.statusCode == 201) {
        return ApiResult.success(null);
      }

      return ApiResult.fail(_extractMessage(parsed) ?? 'Register failed (${res.statusCode})');
    } catch (e) {
      return ApiResult.fail('Network error: $e');
    }
  }

  // --------------------
  // LOGIN
  // Expects token from backend response.
  // Supports access_token or token (top-level or inside "data")
  // --------------------
  static Future<ApiResult<String>> login({
    required String email,
    required String password,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/auth/login');

      final res = await http
          .post(
            uri,
            headers: _jsonHeaders(),
            body: jsonEncode({
              'email': email.trim(),
              'password': password,
            }),
          )
          .timeout(_timeout);

      final parsed = _tryDecodeJson(res.body);

      if (res.statusCode == 200) {
        final token = _extractToken(parsed);
        if (token == null || token.isEmpty) {
          return ApiResult.fail('Login succeeded but token is missing in response.');
        }

        await saveToken(token); // Now token is stored (shared_preferences)
        return ApiResult.success(token);
      }

      return ApiResult.fail(_extractMessage(parsed) ?? 'Login failed (${res.statusCode})');
    } catch (e) {
      return ApiResult.fail('Network error: $e');
    }
  }

  // --------------------
  // Example: protected endpoint
  // --------------------
  static Future<ApiResult<Map<String, dynamic>>> getMe() async {
    try {
      final uri = Uri.parse('$baseUrl/users/me');

      final res = await http
          .get(
            uri,
            headers: await _authHeaders(),
          )
          .timeout(_timeout);

      final parsed = _tryDecodeJson(res.body);

      if (res.statusCode == 200 && parsed is Map<String, dynamic>) {
        return ApiResult.success(parsed);
      }

      return ApiResult.fail(_extractMessage(parsed) ?? 'Failed to load user (${res.statusCode})');
    } catch (e) {
      return ApiResult.fail('Network error: $e');
    }
  }

  // --------------------
  // Helpers
  // --------------------
  static dynamic _tryDecodeJson(String body) {
    try {
      return jsonDecode(body);
    } catch (_) {
      return null;
    }
  }

  static String? _extractMessage(dynamic json) {
    if (json is Map<String, dynamic>) {
      final detail = json['detail'];
      if (detail is String) return detail;

      final message = json['message'];
      if (message is String) return message;

      final error = json['error'];
      if (error is String) return error;
    }
    return null;
  }

  static String? _extractToken(dynamic json) {
    if (json is Map<String, dynamic>) {
      final a = json['access_token'];
      if (a is String) return a;

      final t = json['token'];
      if (t is String) return t;

      final data = json['data'];
      if (data is Map<String, dynamic>) {
        final a2 = data['access_token'];
        if (a2 is String) return a2;

        final t2 = data['token'];
        if (t2 is String) return t2;
      }
    }
    return null;
  }
}
