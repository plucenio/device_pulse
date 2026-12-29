import '../entities/device_reading.dart';
import '../repositories/telemetry_repository.dart';

class GetCurrentDeviceInfoUseCase {
  final TelemetryRepository repository;

  const GetCurrentDeviceInfoUseCase(this.repository);

  Future<DeviceReading> call() {
    return repository.getCurrentDeviceInfo();
  }
}