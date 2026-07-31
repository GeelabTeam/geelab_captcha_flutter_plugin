//
//  GeeLabCaptchaSession.h
//  GeeLabCaptcha.h
//
//  Created by NikoXu on 2020/9/29.
//  Copyright © 2020 GT. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <WebKit/WebKit.h>

NS_ASSUME_NONNULL_BEGIN

@class GeeLabCaptchaSessionConfiguration, GeeLabCaptchaError;

@protocol GeeLabCaptchaSessionTaskDelegate;

/// Captcha session
@interface GeeLabCaptchaSession : NSObject

/// Captcha session task delegate
@property (nullable, nonatomic, weak) id<GeeLabCaptchaSessionTaskDelegate> delegate;

/// The captcha ID of the current captcha session
@property (nonnull, readonly, nonatomic, strong) NSString *captchaID;
/// The serial number of the current captcha session
@property (nullable, readonly, nonatomic, strong) NSString *challenge;
/// The configuration of the current captcha session
@property (nonnull, readonly, nonatomic, strong) GeeLabCaptchaSessionConfiguration *configuration;

/// Create a new captcha session instance
/// @param captchaID The captcha ID
+ (instancetype)sessionWithCaptchaID:(NSString *)captchaID;

/// Create a new captcha session instance.
/// @param captchaID The captcha ID
/// @param configuration The configuration of session
+ (instancetype)sessionWithCaptchaID:(NSString *)captchaID
                       configuration:(nullable GeeLabCaptchaSessionConfiguration *)configuration;

/// Create a new captcha session instance
/// @param captchaID The captcha ID
- (instancetype)initWithCaptchaID:(NSString *)captchaID;

/// Create a new captcha session instance
/// @param captchaID The captcha ID
/// @param configuration The configuration of session
- (instancetype)initWithCaptchaID:(NSString *)captchaID
                    configuration:(nullable GeeLabCaptchaSessionConfiguration *)configuration;

/// Start verification
- (void)verify;

/// Cancel verification
- (void)cancel;

/// Hide GeeLabCaptchaView
- (void)setGeeLabCaptchaViewHidden:(BOOL)isHidden;

/// Adjust the view of the present format behind the verification window
- (void)adjustPresentControllerBehind:(BOOL)isBehind;

/// Adjust window level
- (void)adjustWindowLevel:(double)windowLevel;

/// Obtain the SDK version
+ (NSString *)sdkVersion;

@end

/// Captcha Session Task Delegate
@protocol GeeLabCaptchaSessionTaskDelegate <NSObject>

@required

/// Callback result parameters of captcha session
/// @discussion After getting the parameters of verification results,
///             they need to be submitted to the business server to
///             complete the verification of parameters.
/// @param captchaSession Captcha session
/// @param status Status code. @ “0”/@ “1”: Not finished/finished.
///               When status is @ “1”, it is successful, and the
///               result needs to be secondary validated.
/// @param result Result verification parameters. Example:
///               ```
///               {
///                 challenge = "19080ae5-fe79-4431-9c78-4ee8e0dec798";
///                 captcha_id = "c62d0f270240799b3113b0a5787ead55";
///               }
///               ```
- (void)geelabCaptchaSession:(GeeLabCaptchaSession *)captchaSession
              didReceive:(NSString *)status
                  result:(nullable NSDictionary *)result;

/// Callback errors that occurred in the captcha session
/// @param captchaSession Captcha session
/// @param error Error description object
- (void)geelabCaptchaSession:(GeeLabCaptchaSession *)captchaSession
         didReceiveError:(GeeLabCaptchaError *)error;

@optional

/// Callback status that captcha will be showed
/// @param captchaSession
- (void)geelabCaptchaSessionWillShow:(GeeLabCaptchaSession *)captchaSession;

/// Callback status that WKWebView will be inited
///
/// @discussion As the GeeLabCaptchaSession may be invoked multiple times,
///             resulting in multiple openings and closings,
///             the callback may be triggered multiple times.
///             Please pay attention to handling this.
///             And also avoid switching threads.
///
/// @param captchaSession Current captcha session
/// @param webViewConfiguration WebView configuration of the current captcha session
- (void)geelabCaptchaSession:(GeeLabCaptchaSession *)captchaSession willInitWithWKWebViewConfiguration:(WKWebViewConfiguration *)webViewConfiguration;

@end

NS_ASSUME_NONNULL_END
