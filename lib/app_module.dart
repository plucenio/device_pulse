import 'package:device_pulse/features/telemetry/data/datasources/device_native_datasource.dart';
import 'package:device_pulse/features/telemetry/data/repositories/telemetry_repository.dart';
import 'package:device_pulse/features/telemetry/domain/repositories/itelemetry_repository.dart';
import 'package:device_pulse/features/telemetry/domain/usecases/get_current_device_info_usecase.dart';
import 'package:device_pulse/features/telemetry/presentation/bloc/device_info_bloc.dart';
import 'package:device_pulse/features/telemetry/presentation/pages/device_info_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AppModule extends Module {
  static const String root = '/';

  @override
  void register(ModularContext c) {
    c
    ..addSingleton<IDeviceNativeDataSource>(DeviceNativeDataSource.new)
    ..addSingleton<ITelemetryRepository>(TelemetryRepository.new)
    ..addSingleton<GetCurrentDeviceInfoUseCase>(GetCurrentDeviceInfoUseCase.new)
    ..route(
      root,
      child: (ctx, state) => BlocProvider(
        create: (_) => DeviceInfoBloc(inject<GetCurrentDeviceInfoUseCase>())
          ..add(const DeviceInfoRequested()),
        child: const DeviceInfoPage(),
      ),
    );
  }
}
