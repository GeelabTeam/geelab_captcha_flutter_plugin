import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geelab_flutter_plugin/geelab_flutter_plugin.dart';
import 'package:geelab_flutter_plugin/geelab_session_configuration.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('geelab_flutter_plugin');
  final calls = <MethodCall>[];

  setUp(() {
    calls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      if (call.method == 'getPlatformVersion') {
        return '1.8.11';
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('gets platform version from the GeeLab channel', () async {
    expect(await GeeLabFlutterPlugin.platformVersion, '1.8.11');
  });

  test('constructor sends captcha ID and configuration', () async {
    GeeLabFlutterPlugin(
      'captcha-id',
      GeeLabSessionConfiguration()..language = 'en',
    );
    await Future<void>.delayed(Duration.zero);

    expect(calls, hasLength(1));
    expect(calls.single.method, 'initWithCaptcha');
    expect(calls.single.arguments, <String, dynamic>{
      'captchaId': 'captcha-id',
      'config': <String, dynamic>{'language': 'en'},
    });
  });
}
