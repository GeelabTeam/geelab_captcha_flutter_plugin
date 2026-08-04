import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'geelab_captcha_flutter_plugin_method_channel.dart';

abstract class GeelabCaptchaFlutterPluginPlatform extends PlatformInterface {
  /// Constructs a GeelabCaptchaFlutterPluginPlatform.
  GeelabCaptchaFlutterPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static GeelabCaptchaFlutterPluginPlatform _instance = MethodChannelGeelabCaptchaFlutterPlugin();

  /// The default instance of [GeelabCaptchaFlutterPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelGeelabCaptchaFlutterPlugin].
  static GeelabCaptchaFlutterPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [GeelabCaptchaFlutterPluginPlatform] when
  /// they register themselves.
  static set instance(GeelabCaptchaFlutterPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
