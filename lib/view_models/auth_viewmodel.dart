import 'package:almater_store/core/exception.dart';
import 'package:almater_store/core/result.dart';
import 'package:almater_store/repositories/auth_repository.dart';
import 'package:flutter/foundation.dart';

class AuthViewmodel extends ChangeNotifier {
  final AuthRepository repo;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? error;
  Map<String, dynamic>? userData;
  AuthViewmodel(this.repo);
  //Future<bool> login(String email, String password) async 
  Future<void> login(String email, String password) async {
    _setLoading(true);
    final result = await repo.login(email, password);
    if (result.isSuccess) {
      userData = result.data;
      error = null;
    } else {
      error = _mapErrorToMessage(result.error);
    }
  }

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }

  String? _mapErrorToMessage(ApiException? error) {
    if (error is NetworkException) return "تحقق من اتصال الانترنت";
    if (error is UnauthorizedException) return 'بيانات الاعتماد غير صحيحة.';
    if (error is BadRequestException) return 'طلب غير صالح.';
    if (error is NotFoundException) return 'المورد غير موجود.';
    if (error is ServerErrorException) return 'خطأ في الخادم. حاول لاحقًا.';
    return 'حدث خطأ غير معروف.';
  }
}
