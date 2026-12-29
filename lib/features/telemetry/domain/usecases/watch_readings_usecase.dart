import '../entities/device_reading.dart';
import '../repositories/telemetry_repository.dart';

class WatchReadingsUseCase {
  final TelemetryRepository repository;

  const WatchReadingsUseCase(this.repository);

  Stream<List<DeviceReading>> call() {
    return repository.watchReadings();
  }
}