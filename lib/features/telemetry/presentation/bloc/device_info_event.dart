part of 'device_info_bloc.dart';

sealed class DeviceInfoEvent {
  const DeviceInfoEvent();
}

final class DeviceInfoRequested extends DeviceInfoEvent {
  const DeviceInfoRequested();
}
