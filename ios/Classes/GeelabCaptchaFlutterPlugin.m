#import "GeelabCaptchaFlutterPlugin.h"

@interface GeelabCaptchaFlutterPlugin () <GeeLabCaptchaSessionTaskDelegate>
@property(nonatomic, strong) GeeLabCaptchaSession *captchaSession;
@property(nonatomic, strong) FlutterMethodChannel *channel;
@end

@implementation GeelabCaptchaFlutterPlugin

+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  FlutterMethodChannel *channel = [FlutterMethodChannel methodChannelWithName:@"geelab_captcha_flutter_plugin" binaryMessenger:[registrar messenger]];
  GeelabCaptchaFlutterPlugin *instance = [[GeelabCaptchaFlutterPlugin alloc] init];
  instance.channel = channel;
  [registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
  if ([call.method isEqualToString:@"initWithCaptcha"]) {
    NSDictionary *arguments = call.arguments;
    NSString *captchaID = arguments[@"captchaId"];
    if (![captchaID isKindOfClass:[NSString class]] || captchaID.length == 0) {
      result([FlutterError errorWithCode:@"INVALID_CAPTCHA_ID" message:@"captchaId must be a non-empty string" details:nil]);
      return;
    }
    self.captchaSession = [GeeLabCaptchaSession sessionWithCaptchaID:captchaID configuration:[self configurationFromMap:arguments[@"config"]]];
    self.captchaSession.delegate = self;
    result(nil);
  } else if ([call.method isEqualToString:@"verify"]) {
    [self.captchaSession verify];
    result(nil);
  } else if ([call.method isEqualToString:@"close"]) {
    [self.captchaSession cancel];
    result(nil);
  } else if ([call.method isEqualToString:@"configurationChanged"]) {
    // GeeLab iOS has no equivalent configuration-change API.
    result(nil);
  } else if ([call.method isEqualToString:@"getPlatformVersion"]) {
    result([GeeLabCaptchaSession sdkVersion]);
  } else {
    result(FlutterMethodNotImplemented);
  }
}

- (GeeLabCaptchaSessionConfiguration *)configurationFromMap:(NSDictionary *)parameters {
  GeeLabCaptchaSessionConfiguration *configuration = [GeeLabCaptchaSessionConfiguration defaultConfiguration];
  if (![parameters isKindOfClass:[NSDictionary class]]) return configuration;
  if ([parameters[@"resourcePath"] isKindOfClass:[NSString class]]) configuration.resourcePath = parameters[@"resourcePath"];
  if ([parameters[@"protocol"] isKindOfClass:[NSString class]]) configuration.protocol = parameters[@"protocol"];
  if ([parameters[@"userInterfaceStyle"] isKindOfClass:[NSNumber class]]) configuration.userInterfaceStyle = [parameters[@"userInterfaceStyle"] integerValue];
  if ([parameters[@"backgroundColor"] isKindOfClass:[NSString class]]) configuration.backgroundColor = [self colorFromHex:parameters[@"backgroundColor"]];
  if ([parameters[@"debugEnable"] isKindOfClass:[NSNumber class]]) configuration.debugEnable = [parameters[@"debugEnable"] boolValue];
  if ([parameters[@"canceledOnTouchOutside"] isKindOfClass:[NSNumber class]]) configuration.backgroundUserInteractionEnable = [parameters[@"canceledOnTouchOutside"] boolValue];
  if ([parameters[@"timeout"] isKindOfClass:[NSNumber class]]) configuration.timeout = [parameters[@"timeout"] doubleValue] / 1000.0;
  if ([parameters[@"language"] isKindOfClass:[NSString class]]) configuration.language = parameters[@"language"];
  if ([parameters[@"additionalParameter"] isKindOfClass:[NSDictionary class]]) configuration.additionalParameter = [parameters[@"additionalParameter"] mutableCopy];
  if ([parameters[@"staticServers"] isKindOfClass:[NSArray class]]) configuration.staticServers = parameters[@"staticServers"];
  if ([parameters[@"apiServers"] isKindOfClass:[NSArray class]]) configuration.apiServers = parameters[@"apiServers"];
  return configuration;
}

- (UIColor *)colorFromHex:(NSString *)value {
  NSString *hex = [[value stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] stringByReplacingOccurrencesOfString:@"#" withString:@""];
  unsigned long long color = 0;
  [[NSScanner scannerWithString:hex] scanHexLongLong:&color];
  CGFloat alpha = 1.0, red = 0, green = 0, blue = 0;
  if (hex.length == 8) { alpha = ((color >> 24) & 0xFF) / 255.0; red = ((color >> 16) & 0xFF) / 255.0; green = ((color >> 8) & 0xFF) / 255.0; blue = (color & 0xFF) / 255.0; }
  else if (hex.length == 6) { red = ((color >> 16) & 0xFF) / 255.0; green = ((color >> 8) & 0xFF) / 255.0; blue = (color & 0xFF) / 255.0; }
  return [UIColor colorWithRed:red green:green blue:blue alpha:alpha];
}

- (void)geelabCaptchaSession:(GeeLabCaptchaSession *)captchaSession didReceive:(NSString *)status result:(NSDictionary *)result {
  [self.channel invokeMethod:@"onResult" arguments:@{ @"status": status ?: @"0", @"result": result ?: @{} }];
}

- (void)geelabCaptchaSession:(GeeLabCaptchaSession *)captchaSession didReceiveError:(GeeLabCaptchaError *)error {
  [self.channel invokeMethod:@"onError" arguments:@{ @"code": error.code ?: @"", @"msg": error.msg ?: @"", @"desc": error.desc ?: @{} }];
}

- (void)geelabCaptchaSessionWillShow:(GeeLabCaptchaSession *)captchaSession {
  [self.channel invokeMethod:@"onShow" arguments:@{ @"show": @"1" }];
}

@end
