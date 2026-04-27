import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'device_info_plugin_method_channel.dart';

abstract class DeviceInfoPluginPlatform extends PlatformInterface {
  DeviceInfoPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static DeviceInfoPluginPlatform _instance = MethodChannelDeviceInfoPlugin();

  static DeviceInfoPluginPlatform get instance => _instance;

  static set instance(DeviceInfoPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<Map<String, dynamic>> getDeviceInfo() {
    throw UnimplementedError('getDeviceInfo() has not been implemented.');
  }
}
