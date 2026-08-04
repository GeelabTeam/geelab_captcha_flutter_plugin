import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geelab_captcha_flutter_plugin/geelab_captcha_flutter_plugin_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelGeelabCaptchaFlutterPlugin platform = MethodChannelGeelabCaptchaFlutterPlugin();
  const MethodChannel channel = MethodChannel('geelab_captcha_flutter_plugin');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '42';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });
}
