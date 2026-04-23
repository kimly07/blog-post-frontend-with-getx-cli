import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final secureStorage = FlutterSecureStorage();
  final accessTokenKey = 'token';
  final refreshTokenKey = 'refresh_token';

  Future<void> saveToken(String accessToken,String refreshToken) async {
    await secureStorage.write(key: accessTokenKey, value: accessToken);
    await secureStorage.write(key: refreshTokenKey, value: refreshToken);
  }

  Future<String?> getAccessToken() async {
    return await secureStorage.read(key: accessTokenKey);
  }

  Future<void> deleteToken() async {
    await secureStorage.deleteAll();
  }

  Future<void> saveRole(String role) async {
    await secureStorage.write(key: 'role', value: role);
  }

  Future<String?> getRole() async {
    return await secureStorage.read(key: 'role');
  }
}
