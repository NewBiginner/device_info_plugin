import Flutter
import UIKit

public class DeviceInfoPlugin: NSObject, FlutterPlugin {

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "device_info_plugin",
            binaryMessenger: registrar.messenger()
        )
        let instance = DeviceInfoPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getDeviceInfo":
            result(getDeviceInfo())
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func getDeviceInfo() -> [String: Any?] {
        let device = UIDevice.current
        return [
            "name": device.name,
            "model": device.model,
            "localizedModel": device.localizedModel,
            "systemName": device.systemName,
            "systemVersion": device.systemVersion,
            "identifierForVendor": device.identifierForVendor?.uuidString,
            "isPhysicalDevice": !isSimulator(),
            "machine": machineName(),
        ]
    }

    /// Returns true when running inside the iOS Simulator.
    private func isSimulator() -> Bool {
        #if targetEnvironment(simulator)
        return true
        #else
        return false
        #endif
    }

    /// Returns the raw machine hardware identifier (e.g. "iPhone15,2", "arm64").
    private func machineName() -> String {
        var systemInfo = utsname()
        uname(&systemInfo)
        return withUnsafeBytes(of: &systemInfo.machine) { bytes in
            bytes
                .prefix(while: { $0 != 0 })
                .map { Character(UnicodeScalar($0)) }
                .map { String($0) }
                .joined()
        }
    }
}
