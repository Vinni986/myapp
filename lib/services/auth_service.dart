import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const _jwtKey = 'jwt_token';
  static const _userIdKey = 'user_id';
  static const _emailKey = 'user_email';
  static const _nameKey = 'user_name';
  static const _digilockerIdKey = 'digilocker_id';

  // Your Node.js server URL
  // Android emulator: 10.0.2.2
  // Real device on same WiFi: use your computer IP (e.g., 192.168.1.x)
  // iOS simulator: localhost
  static const String serverUrl = 'http://192.168.31.131:8003';

  static Future<void> saveLoginData({
    required String jwt,
    required String userId,
    required String email,
    String? name,
  }) async {
    await _storage.write(key: _jwtKey, value: jwt);
    await _storage.write(key: _userIdKey, value: userId);
    await _storage.write(key: _emailKey, value: email);
    if (name != null) {
      await _storage.write(key: _nameKey, value: name);
    }
  }

  static Future<void> saveDigilockerId(String id) async {
    await _storage.write(key: _digilockerIdKey, value: id);
  }

  static Future<String?> getJwt() async {
    return await _storage.read(key: _jwtKey);
  }

  static Future<Map<String, String?>> getUserData() async {
    return {
      'jwt': await _storage.read(key: _jwtKey),
      'userId': await _storage.read(key: _userIdKey),
      'email': await _storage.read(key: _emailKey),
      'name': await _storage.read(key: _nameKey),
      'digilockerId': await _storage.read(key: _digilockerIdKey),
    };
  }

  static Future<bool> isLoggedIn() async {
    final jwt = await _storage.read(key: _jwtKey);
    return jwt != null && jwt.isNotEmpty;
  }

  static Future<void> logout() async {
    await _storage.deleteAll();
  }

  static String getLoginUrl() {
    return '$serverUrl/auth/digilocker/login';
  }

  static String getMockLoginUrl() {
    return '$serverUrl/auth/mock-login';
  }
}
