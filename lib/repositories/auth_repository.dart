import 'package:almater_store/core/exception.dart';
import 'package:almater_store/core/result.dart';
import 'package:almater_store/network/auth_api.dart';
import 'package:almater_store/storage/tokenStore.dart';

class AuthRepository {
  AuthApi api;
  AuthRepository(this.api);

  Future<Result<Map<String, dynamic>>> login(
    String email,
    String password,
  ) async {
    try {
      final data = await api.login(email, password);
      if (data['token'] != null) {
        await TokenStore.saveToken(data['token'] as String);
      }
      return Result.success(data);
    } catch (e) {
      if (e is ApiException) {
        return Result.failure(e);
      } else {
        return Result.failure(UnKnownException(e.toString()));
      }
    }
  }

  Future<void> logout() async {
    await TokenStore.removeToken();
  }
}
