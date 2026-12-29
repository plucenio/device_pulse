import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // With the UIScene lifecycle, `window` is nil at launch; the engine is only
  // available once the storyboard's FlutterViewController creates it.
  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: "com.devicepulse/device_info",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )

    channel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
      guard call.method == "getDeviceInfo" else {
        result(FlutterMethodNotImplemented)
        return
      }

      self.receiveDeviceInfo(result: result)
    }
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