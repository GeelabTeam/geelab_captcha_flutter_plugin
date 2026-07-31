import 'dart:ui';

import 'geelab_enum.dart';

class GeeLabSessionConfiguration {
  String? resourcePath;
  String? protocol;
  GeeLabCaptchaUserInterfaceStyle? userInterfaceStyle;
  Color? backgroundColor;
  bool? debugEnable;
  bool? logEnable;
  bool? canceledOnTouchOutside;
  int? timeout;
  String? language;
  List<String>? staticServers;
  List<String>? apiServers;
  Map<String, dynamic>? additionalParameter;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourcePath': resourcePath,
      'protocol': protocol,
      'userInterfaceStyle': userInterfaceStyle?.index,
      'backgroundColor': backgroundColor?.toARGB32().toRadixString(16),
      'debugEnable': debugEnable,
      'logEnable': logEnable,
      'canceledOnTouchOutside': canceledOnTouchOutside,
      'timeout': timeout,
      'language': language,
      'additionalParameter': additionalParameter,
      'staticServers': staticServers,
      'apiServers': apiServers,
    }..removeWhere((_, value) => value == null);
  }
}
