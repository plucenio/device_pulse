part of 'device_info_bloc.dart';

sealed class DeviceInfoState {
  const DeviceInfoState();
}

final class DeviceInfoInitial extends DeviceInfoState {
  const DeviceInfoInitial();
}

final class DeviceInfoLoading extends DeviceInfoState {
  const DeviceInfoLoading();
}

final class DeviceInfoLoaded extends DeviceInfoState {
  final Map<String, dynamic> info;

  const DeviceInfoLoaded(this.info);

  int? get batteryLevel => info['batteryLevel'] as int?;
  String? get deviceModel => info['deviceModel'] as String?;
}

final class DeviceInfoFailure extends DeviceInfoState {
  final String message;

  const DeviceInfoFailure(this.message);
}
