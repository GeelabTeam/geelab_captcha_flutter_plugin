import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:geelab_captcha_flutter_plugin/geelab_captcha_flutter_plugin.dart';
import 'package:geelab_captcha_flutter_plugin/geelab_session_configuration.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  static const MethodChannel _demoChannel = MethodChannel('geelab_flutter_demo');
  String _platformVersion = 'Unknown';
  String _status = '请输入 captcha ID 后开始验证';
  final List<String> _events = <String>[];
  final _captchaIdController = TextEditingController();
  GeelabCaptchaFlutterPlugin? _captcha;

  @override
  void initState() {
    super.initState();
    _demoChannel.setMethodCallHandler(_handleDemoMethodCall);
    initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    String platformVersion;
    platformVersion = await GeelabCaptchaFlutterPlugin.platformVersion ?? 'Unknown platform version';

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _platformVersion = platformVersion;
    });
  }

  @override
  void dispose() {
    _demoChannel.setMethodCallHandler(null);
    _captcha?.close();
    _captchaIdController.dispose();
    super.dispose();
  }

  void _startVerification() {
    final captchaId = _captchaIdController.text.trim();
    if (captchaId.isEmpty) {
      setState(() => _status = '请输入 captcha ID');
      return;
    }

    _captcha?.close();
    final configuration = GeeLabSessionConfiguration()..logEnable = false;
    _captcha = GeelabCaptchaFlutterPlugin(captchaId, configuration)
      ..addEventHandler(
        onShow: (_) => _recordEvent('验证码已展示'),
        onResult: (event) => _recordEvent('验证结果: $event'),
        onError: (event) => _recordEvent('验证错误: $event'),
      )
      ..verify();
    _recordEvent('正在发起验证');
  }

  Future<void> _handleDemoMethodCall(MethodCall call) async {
    if (call.method != 'configurationChanged') return;
    _captcha?.configurationChanged(Map<String, dynamic>.from(call.arguments as Map));
    _recordEvent('页面配置变化已转发至 GeeLab SDK');
  }

  void _closeVerification() {
    _captcha?.close();
    _recordEvent('验证已关闭');
  }

  void _recordEvent(String event) {
    if (!mounted) return;
    setState(() {
      _status = event;
      _events.insert(0, event);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin example app'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text('SDK 版本: $_platformVersion'),
              const SizedBox(height: 16),
              TextField(
                controller: _captchaIdController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Captcha ID',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _startVerification,
                child: const Text('开始验证'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _closeVerification,
                child: const Text('关闭验证'),
              ),
              const SizedBox(height: 16),
              Text('页面配置变化监控: $_status'),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: _events.length,
                  itemBuilder: (context, index) => ListTile(
                    dense: true,
                    title: Text(_events[index]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
