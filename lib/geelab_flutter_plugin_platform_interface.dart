import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'geelab_flutter_plugin_method_channel.dart';

abstract class GeelabFlutterPluginPlatform extends PlatformInterface {
  /// Constructs a GeelabFlutterPluginPlatform.
  GeelabFlutterPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static GeelabFlutterPluginPlatform _instance = MethodChannelGeelabFlutterPlugin();

  /// The default instance of [GeelabFlutterPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelGeelabFlutterPlugin].
  static GeelabFlutterPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [GeelabFlutterPluginPlatform] when
  /// they register themselves.
  static set instance(GeelabFlutterPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
