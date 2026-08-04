import 'package:flutter_test/flutter_test.dart';
import 'package:geelab_captcha_flutter_plugin/geelab_enum.dart';
import 'package:geelab_captcha_flutter_plugin/geelab_session_configuration.dart';

void main() {
  test('serializes configured session values', () {
    final configuration = GeeLabSessionConfiguration()
      ..timeout = 8000
      ..language = 'en'
      ..userInterfaceStyle = GeeLabCaptchaUserInterfaceStyle.dark
      ..apiServers = <String>['api.geelab.example'];

    expect(configuration.toMap(), <String, dynamic>{
      'userInterfaceStyle': 2,
      'timeout': 8000,
      'language': 'en',
      'apiServers': <String>['api.geelab.example'],
    });
  });
}
