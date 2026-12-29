import 'package:device_pulse/features/telemetry/data/datasources/device_native_datasource.dart';
import 'package:device_pulse/features/telemetry/domain/repositories/itelemetry_repository.dart';

class TelemetryRepository implements ITelemetryRepository {
   final IDeviceNativeDataSource _dataSource;

   const TelemetryRepository(this._dataSource);

   @override
   Future<Map<String, dynamic>> getDeviceInfo() {
     return _dataSource.getDeviceInfo();
   }
}