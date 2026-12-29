import 'package:flutter/services.dart';

abstract class IDeviceNativeDataSource {
  Future<Map<String, dynamic>> getDeviceInfo();
}

class DeviceNativeDataSource implements IDeviceNativeDataSource {
  final MethodChannel methodChannel;

  DeviceNativeDataSource({
    MethodChannel? methodChannel,
  }) : methodChannel =
            methodChannel ?? const MethodChannel('com.devicepulse/device_info');

  @override
  Future<Map<String, dynamic>> getDeviceInfo() async {
    try {
      final result =
          await methodChannel.invokeMapMethod<String, dynamic>('getDeviceInfo');

      if (result == null) {
        throw PlatformException(
          code: 'NULL_RESULT',
          message: 'Native platform returned null device info.',
        );
      }

      return result;
    } on PlatformException {
      rethrow;
    }
  }
}