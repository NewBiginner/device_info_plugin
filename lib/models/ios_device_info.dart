/// Holds device information specific to iOS.
class IosDeviceInfo {
  /// The device name set by the user (e.g. "Jane's iPhone").
  final String name;

  /// The device model identifier (e.g. "iPhone15,2").
  final String model;

  /// A human-readable device type (e.g. "iPhone", "iPad").
  final String localizedModel;

  /// The current operating system name (e.g. "iOS").
  final String systemName;

  /// The current operating system version (e.g. "17.0").
  final String systemVersion;

  /// The unique identifier for the device vendor (UUID).
  /// May be null if the user has reset advertising identifiers.
  final String? identifierForVendor;

  /// Whether the device is a physical device or a simulator.
  final bool isPhysicalDevice;

  /// The machine hardware identifier (e.g. "arm64").
  final String machine;

  const IosDeviceInfo({
    required this.name,
    required this.model,
    required this.localizedModel,
    required this.systemName,
    required this.systemVersion,
    this.identifierForVendor,
    required this.isPhysicalDevice,
    required this.machine,
  });

  factory IosDeviceInfo.fromMap(Map<String, dynamic> map) {
    return IosDeviceInfo(
      name: map['name'] as String? ?? '',
      model: map['model'] as String? ?? '',
      localizedModel: map['localizedModel'] as String? ?? '',
      systemName: map['systemName'] as String? ?? '',
      systemVersion: map['systemVersion'] as String? ?? '',
      identifierForVendor: map['identifierForVendor'] as String?,
      isPhysicalDevice: map['isPhysicalDevice'] as bool? ?? true,
      machine: map['machine'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'model': model,
        'localizedModel': localizedModel,
        'systemName': systemName,
        'systemVersion': systemVersion,
        'identifierForVendor': identifierForVendor,
        'isPhysicalDevice': isPhysicalDevice,
        'machine': machine,
      };

  @override
  String toString() => 'IosDeviceInfo('
      'name: $name, '
      'model: $model, '
      'localizedModel: $localizedModel, '
      'systemName: $systemName, '
      'systemVersion: $systemVersion, '
      'isPhysicalDevice: $isPhysicalDevice)';
}
