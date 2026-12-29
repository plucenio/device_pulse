import 'package:device_pulse/features/telemetry/presentation/bloc/device_info_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class DeviceInfoPage extends StatelessWidget {
  const DeviceInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceInfoBloc, DeviceInfoState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('DevicePulse'),
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: switch (state) {
                DeviceInfoInitial() =>
                  const Text('Nenhum dado disponível.'),
                DeviceInfoLoading() => const CircularProgressIndicator(),
                DeviceInfoFailure(:final message) => Text(
                    message,
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                DeviceInfoLoaded() => _DeviceInfoCard(state),
              },
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: state is DeviceInfoLoading
                ? null
                : () => context
                    .read<DeviceInfoBloc>()
                    .add(const DeviceInfoRequested()),
            icon: const Icon(Icons.refresh),
            label: const Text('Atualizar'),
          ),
        );
      },
    );
  }
}

class _DeviceInfoCard extends StatelessWidget {
  final DeviceInfoLoaded state;

  const _DeviceInfoCard(this.state);

  @override
  Widget build(BuildContext context) {
    final battery = state.batteryLevel;
    final textStyle = Theme.of(context).textTheme.titleMedium;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.phone_android),
                const SizedBox(width: 8),
                Text('Modelo: ${state.deviceModel}', style: textStyle),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.battery_std),
                const SizedBox(width: 8),
                Text(
                  battery == -1
                      ? 'Bateria: indisponível (simulador)'
                      : 'Bateria: $battery%',
                  style: textStyle,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
