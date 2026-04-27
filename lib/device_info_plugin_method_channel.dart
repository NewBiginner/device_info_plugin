import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'device_info_plugin_platform_interface.dart';

class MethodChannelDeviceInfoPlugin extends DeviceInfoPluginPlatform {
  @visibleForTesting
  final methodChannel = const MethodChannel('device_info_plugin');

  @override
  Future<Map<String, dynamic>> getDeviceInfo() async {
  final result = await methodChannel.invokeMapMethod<String, dynamic>(
    'getDeviceInfo',   // ← 這裡必須是 getDeviceInfo
  );
  return result ?? {};
}
}
