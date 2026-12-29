import '../entities/device_reading.dart';

abstract class TelemetryRepository {
  /// Escuta em tempo real as leituras salvas (ideal para Firebase snapshots).
  Stream<List<DeviceReading>> watchReadings();

  /// Captura os dados nativos atuais do aparelho via MethodChannel.
  Future<DeviceReading> getCurrentDeviceInfo();

  /// Persiste uma nova leitura.
  Future<void> saveReading(DeviceReading reading);
}