// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:geelab_captcha_flutter_plugin_example/main.dart';

void main() {
  testWidgets('shows CAPTCHA verification controls', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    expect(find.text('开始验证'), findsOneWidget);
    expect(find.textContaining('页面配置变化监控'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}
