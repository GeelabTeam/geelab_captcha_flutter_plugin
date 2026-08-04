#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint geelab_captcha_flutter_plugin.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'geelab_captcha_flutter_plugin'
  s.version          = '0.0.1'
  s.summary          = 'Flutter bridge for GeeLab CAPTCHA SDK.'
  s.description      = <<-DESC
Flutter bridge for GeeLab CAPTCHA SDK.
                       DESC
  s.homepage         = 'https://www.geelab.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'GeeLab' => 'support@geelab.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.public_header_files = 'Classes/**/*.h'
  s.dependency 'Flutter'
  s.platform = :ios, '12.0'
  s.resources = 'Libraries/GeeLabCaptcha.bundle'
  s.vendored_frameworks = 'Libraries/GeeLabCaptcha.xcframework'
  s.frameworks = 'WebKit'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  # s.resource_bundles = {'geelab_captcha_flutter_plugin_privacy' => ['Resources/PrivacyInfo.xcprivacy']}
end
