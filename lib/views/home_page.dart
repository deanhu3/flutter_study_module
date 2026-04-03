import 'package:flutter/material.dart';

import 'login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.username});

  final String username;

  void _logout(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('首页'),
        actions: [
          TextButton(
            onPressed: () => _logout(context),
            child: const Text('退出登录'),
          ),
        ],
      ),
      body: Center(
        child: Text(
          '欢迎，$username',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}
