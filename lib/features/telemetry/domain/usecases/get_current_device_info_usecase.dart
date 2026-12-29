import 'package:device_pulse/features/telemetry/domain/repositories/itelemetry_repository.dart';
import 'package:flutter_modular/flutter_modular.dart';

class GetCurrentDeviceInfoUseCase {

  const GetCurrentDeviceInfoUseCase();

  Future<Map<String, dynamic>> call() { 
    final repository = inject<ITelemetryRepository>();
    return repository.getDeviceInfo();
  }
}