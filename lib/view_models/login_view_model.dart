import 'package:flutter/foundation.dart';

import '../repositories/auth_repository.dart';

/// 登录 ViewModel：持有表单状态与业务调用，通过 [notifyListeners] 驱动 UI。
class LoginViewModel extends ChangeNotifier {
  LoginViewModel({AuthRepository? repository})
      : _repository = repository ?? AuthRepository();

  final AuthRepository _repository;

  String _username = '';
  String _password = '';
  bool _isLoading = false;
  String? _errorMessage;

  String get username => _username;
  String get password => _password;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setUsername(String value) {
    _username = value;
    _clearError();
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    _clearError();
    notifyListeners();
  }

  void _clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
    }
  }

  /// 登录成功返回 `true`，失败返回 `false`（错误信息在 [errorMessage]）。
  Future<bool> submit() async {
    if (_isLoading) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.login(
        username: _username,
        password: _password,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } on AuthFailure catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (_) {
      _errorMessage = '登录失败，请稍后重试';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
