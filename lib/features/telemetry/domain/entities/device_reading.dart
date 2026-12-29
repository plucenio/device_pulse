class DeviceReading {
  final String id;
  final int batteryLevel;
  final String deviceModel;
  final DateTime timestamp;

  const DeviceReading({
    required this.id,
    required this.batteryLevel,
    required this.deviceModel,
    required this.timestamp,
  });
}