/// 登录数据层：负责与后端/本地校验交互（此处为模拟实现）。
class AuthRepository {
  AuthRepository();

  /// 模拟网络延迟与校验。演示账号：`demo` / `demo123`
  Future<void> login({
    required String username,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final u = username.trim();
    final p = password.trim();

    if (u.isEmpty || p.isEmpty) {
      throw const AuthFailure('请输入用户名和密码');
    }

    if (u == 'demo' && p == 'demo123') {
      return;
    }

    throw const AuthFailure('用户名或密码错误');
  }
}

class AuthFailure implements Exception {
  const AuthFailure(this.message);
  final String message;

  @override
  String toString() => message;
}
