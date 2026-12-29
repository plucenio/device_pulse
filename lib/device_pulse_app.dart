import 'package:device_pulse/features/telemetry/domain/usecases/get_current_device_info_usecase.dart';
import 'package:device_pulse/features/telemetry/presentation/pages/device_info_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class DevicePulseApp extends StatelessWidget {
  const DevicePulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => ThemeCubit(), 
      child: MaterialApp(
      title: 'DevicePulse',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
        home: DeviceInfoPage(
          usecase: GetCurrentDeviceInfoUseCase(),
        ),
      ),
    );
  }
}

class ThemeCubit extends Cubit<ThemeData> {
  /// {@macro brightness_cubit}
  ThemeCubit() : super(_lightTheme);

  static final _lightTheme = ThemeData.light();
  static final _darkTheme = ThemeData.dark();

  /// Toggles the current brightness between light and dark.
  void toggleTheme() {
    emit(state.brightness == Brightness.dark ? _lightTheme : _darkTheme);
  }
}