import 'package:flutter/services.dart';

/// Інший бік каналу описано в AppDelegate.swift та MainActivity.kt.
const _channel = MethodChannel('com.claymory/app_settings');

/// Відкриває сторінку Claymory в налаштуваннях телефона.
Future<void> openAppSettings() => _channel.invokeMethod<void>('open');
