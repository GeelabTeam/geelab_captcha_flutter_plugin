import 'dart:async';

import 'package:flutter/services.dart';

import 'geelab_session_configuration.dart';

typedef GeeLabEventHandler = void Function(Map<String, dynamic> event);

class GeelabCaptchaFlutterPlugin {
  GeelabCaptchaFlutterPlugin(String captchaId, [GeeLabSessionConfiguration? config]) {
    _channel.invokeMethod<void>('initWithCaptcha', <String, dynamic>{
      'captchaId': captchaId,
      if (config != null) 'config': config.toMap(),
    });
  }

  static const MethodChannel _channel = MethodChannel('geelab_captcha_flutter_plugin');

  static Future<String?> get platformVersion =>
      _channel.invokeMethod<String>('getPlatformVersion');

  GeeLabEventHandler? _onShow;
  GeeLabEventHandler? _onResult;
  GeeLabEventHandler? _onError;

  void verify() => _channel.invokeMethod<void>('verify');

  void close() => _channel.invokeMethod<void>('close');

  void configurationChanged(Map<String, dynamic> newConfig) {
    _channel.invokeMethod<void>('configurationChanged', <String, dynamic>{
      'newConfig': newConfig,
    });
  }

  void addEventHandler({
    GeeLabEventHandler? onShow,
    GeeLabEventHandler? onResult,
    GeeLabEventHandler? onError,
  }) {
    _onShow = onShow;
    _onResult = onResult;
    _onError = onError;
    _channel.setMethodCallHandler(_handleNativeEvent);
  }

  Future<void> _handleNativeEvent(MethodCall call) async {
    final event = Map<String, dynamic>.from(call.arguments as Map);
    switch (call.method) {
      case 'onShow':
        _onShow?.call(event);
      case 'onResult':
        _onResult?.call(event);
      case 'onError':
        _onError?.call(event);
      default:
        throw UnsupportedError('Unrecognized GeeLab native event: ${call.method}');
    }
  }
}
