import 'package:flutter/services.dart';

abstract class DeviceNativeDataSource {
  Future getDeviceInfo();
}

class DeviceNativeDataSourceImpl implements DeviceNativeDataSource {
  final MethodChannel methodChannel;

  DeviceNativeDataSourceImpl({
    MethodChannel? methodChannel,
  }) : methodChannel =
            methodChannel ?? const MethodChannel('com.devicepulse/device_info');

  @override
  Future getDeviceInfo() async {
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