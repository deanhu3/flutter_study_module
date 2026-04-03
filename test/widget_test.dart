// This is a basic Flutter widget test.

import 'package:flutter_test/flutter_test.dart';

import 'package:study_module/main.dart';

void main() {
  testWidgets('App shows login page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('登录'), findsWidgets);
    expect(find.text('用户名'), findsOneWidget);
    expect(find.text('密码'), findsOneWidget);
  });
}
