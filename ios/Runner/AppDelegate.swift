import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller = window?.rootViewController as! FlutterViewController
    let channel = FlutterMethodChannel(
      name: "com.devicepulse/device_info",
      binaryMessenger: controller.binaryMessenger
    )

    channel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
      guard call.method == "getDeviceInfo" else {
        result(FlutterMethodNotImplemented)
        return
      }

      self.receiveDeviceInfo(result: result)
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func receiveDeviceInfo(result: FlutterResult) {
    let device = UIDevice.current
    device.isBatteryMonitoringEnabled = true

    // No simulador do iOS, batteryState costuma ser .unknown e retorna -1.0
    let rawLevel = device.batteryLevel
    let batteryPercentage = rawLevel >= 0 ? Int(rawLevel * 100) : -1

    let payload: [String: Any] = [
      "batteryLevel": batteryPercentage,
      "deviceModel": device.model
    ]

    result(payload)
  }
}