/// Holds device information specific to Android.
class AndroidDeviceInfo {
  /// The consumer-friendly name of the device (e.g. "Pixel 7").
  final String model;

  /// The device manufacturer (e.g. "Google").
  final String manufacturer;

  /// The device brand (e.g. "google").
  final String brand;

  /// The Android OS version string (e.g. "13").
  final String version;

  /// The Android SDK version number (e.g. 33).
  final int sdkInt;

  /// A string uniquely identifying the device hardware.
  final String hardware;

  /// The name of the underlying board (e.g. "oriole").
  final String board;

  /// The type of build (e.g. "user", "userdebug").
  final String type;

  /// The build fingerprint string.
  final String fingerprint;

  /// Whether the device is a physical device or an emulator.
  final bool isPhysicalDevice;

  const AndroidDeviceInfo({
    required this.model,
    required this.manufacturer,
    required this.brand,
    required this.version,
    required this.sdkInt,
    required this.hardware,
    required this.board,
    required this.type,
    required this.fingerprint,
    required this.isPhysicalDevice,
  });

  factory AndroidDeviceInfo.fromMap(Map<String, dynamic> map) {
    return AndroidDeviceInfo(
      model: map['model'] as String? ?? '',
      manufacturer: map['manufacturer'] as String? ?? '',
      brand: map['brand'] as String? ?? '',
      version: map['version'] as String? ?? '',
      sdkInt: map['sdkInt'] as int? ?? 0,
      hardware: map['hardware'] as String? ?? '',
      board: map['board'] as String? ?? '',
      type: map['type'] as String? ?? '',
      fingerprint: map['fingerprint'] as String? ?? '',
      isPhysicalDevice: map['isPhysicalDevice'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() => {
        'model': model,
        'manufacturer': manufacturer,
        'brand': brand,
        'version': version,
        'sdkInt': sdkInt,
        'hardware': hardware,
        'board': board,
        'type': type,
        'fingerprint': fingerprint,
        'isPhysicalDevice': isPhysicalDevice,
      };

  @override
  String toString() => 'AndroidDeviceInfo('
      'model: $model, '
      'manufacturer: $manufacturer, '
      'brand: $brand, '
      'version: $version, '
      'sdkInt: $sdkInt, '
      'isPhysicalDevice: $isPhysicalDevice)';
}
