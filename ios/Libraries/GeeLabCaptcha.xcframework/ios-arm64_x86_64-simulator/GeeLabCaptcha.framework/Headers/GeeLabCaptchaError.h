//
//  GeeLabCaptchaError.h
//  GeeLabCaptcha
//
//  Created by NikoXu on 2020/9/30.
//  Copyright © 2020 GT. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Illegal parameter. Please check the parameters you entered.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeInvalidParameter;
/// Operation failed. Check the description in detail.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeOperationFail;
/// Lack of resources. Please check if the `GeeLabCaptcha.bundle` file is imported correctly.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeMissedResource;

/// Verification is canceled by the user.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeUserDidCancel;

/// Failed to load file. Please check if the `GeeLabCaptcha.bundle` file
/// is complete or if the configured remote static resource is accessible.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeLoadFileFailure;
/// Request timeout.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeTimeout;
/// Evaluating javascript script fail.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeEvaluatingJavascriptFail;
/// Javascript returns an error.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeJavascriptError;
/// WebView memory warning.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeWebViewMemoryWarning;

/// Unknown error.
FOUNDATION_EXPORT NSString * const GeeLabCaptchaErrorCodeUnknown;

/// Error description object
@interface GeeLabCaptchaError : NSObject

/// Error code, and can be used for matching processing.
@property (readonly, nonatomic, strong) NSString *code;
/// Error message. can be used for user interface display.
@property (readonly, nonatomic, strong) NSString *msg;
/// Detailed description of the error,
/// which is used to troubleshoot problems in detail.
@property (readonly, nonatomic, strong) NSDictionary *desc;

@end

NS_ASSUME_NONNULL_END
