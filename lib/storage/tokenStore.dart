import 'package:get_storage/get_storage.dart';

class TokenStore {
  static final _box = GetStorage();
  static final _key = 'token';
  static Future<void> saveToken(String token) async {
    await _box.write(_key, token);
  }

  static String? getToken() {
    return _box.read(_key);
  }

  static Future<void> removeToken() async {
    await _box.remove(_key);
  }
}
