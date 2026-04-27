import 'dart:io';
import 'device_info_plugin_platform_interface.dart';
import 'models/android_device_info.dart';
import 'models/ios_device_info.dart';

export 'models/android_device_info.dart';
export 'models/ios_device_info.dart';

class DeviceInfoPlugin {
  /// Returns device info for the current platform.
  /// Throws [UnsupportedError] on platforms other than Android and iOS.
  Future<AndroidDeviceInfo> get androidInfo async {
    if (!Platform.isAndroid) {
      throw UnsupportedError('androidInfo is only available on Android.');
    }
    final data = await DeviceInfoPluginPlatform.instance.getDeviceInfo();
    return AndroidDeviceInfo.fromMap(data);
  }

  Future<IosDeviceInfo> get iosInfo async {
    if (!Platform.isIOS) {
      throw UnsupportedError('iosInfo is only available on iOS.');
    }
    final data = await DeviceInfoPluginPlatform.instance.getDeviceInfo();
    return IosDeviceInfo.fromMap(data);
  }
}
