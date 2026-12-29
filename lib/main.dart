import 'package:device_pulse/app_module.dart';
import 'package:device_pulse/features/telemetry/presentation/pages/device_pulse_app.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(
    ModularApp(module: AppModule(), child: const DevicePulseApp()),
  );