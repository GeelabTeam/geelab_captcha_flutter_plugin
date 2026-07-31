//
//  GeeLabCaptchaSessionConfiguration.h
//  GeeLabCaptcha
//
//  Created by NikoXu on 2020/9/30.
//  Copyright © 2020 GT. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// User interface style
typedef NS_ENUM(NSInteger, GeeLabCaptchaUserInterfaceStyle) {
    /** Follow system */
    GeeLabCaptchaUserInterfaceStyleSystem = 0,
    /** Light */
    GeeLabCaptchaUserInterfaceStyleLight,
    /** Dark */
    GeeLabCaptchaUserInterfaceStyleDark,
    /** Default */
    GeeLabCaptchaUserInterfaceStyleDefault = GeeLabCaptchaUserInterfaceStyleLight
};

/// Captcha session configuration
@interface GeeLabCaptchaSessionConfiguration : NSObject <NSCoding>

/// The path of static resources, which is empty by default.
@property (nullable, nonatomic, strong) NSString *resourcePath;
/// Protocol for remote access to static resources, default is @ “https”.
@property (nullable, nonatomic, strong) NSString *protocol;
@property (nullable, nonatomic, strong) NSArray<NSString *> *staticServers;
@property (nullable, nonatomic, strong) NSArray<NSString *> *apiServers;

/// User interface and statusBar style, which is white by default.
@property (nonatomic, assign) GeeLabCaptchaUserInterfaceStyle userInterfaceStyle;

/// Defines color for captcha background. Default is transparent.
@property (nonatomic, strong) UIColor *backgroundColor;

/// Determines whether the debug information is shown on background,
/// which is disable by default.
@property (nonatomic, assign) BOOL debugEnable;
/// Determines whether the background is able to interact,
/// which is disable by default.
@property (nonatomic, assign) BOOL backgroundUserInteractionEnable;
/// The timeout of each request. Default is 8.0s.
@property (nonatomic, assign) NSTimeInterval timeout;
/// Defines Language for captcha, which is same as system language by default.
/// Display in English, if not supported.
/// Please refer to the language short code(ISO 639-2 standard) for setting the language.
@property (nonatomic, strong) NSString *language;

/// The supported interface orientations.
@property (assign, nonatomic) UIInterfaceOrientationMask supportedInterfaceOrientations;

/// Additional parameter, which is empty by default.
/// Parameters will be assembled and submitted to the captcha server.
@property (nullable, nonatomic, strong) NSMutableDictionary *additionalParameter;

/// Get a default configuration.
+ (GeeLabCaptchaSessionConfiguration *)defaultConfiguration;

@end

NS_ASSUME_NONNULL_END
