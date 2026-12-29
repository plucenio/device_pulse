import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'features/telemetry/data/datasources/device_native_datasource.dart';

void main() {
  runApp(const DevicePulseApp());
}

class DevicePulseApp extends StatelessWidget {
  const DevicePulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevicePulse',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: DeviceInfoPage(
        dataSource: DeviceNativeDataSourceImpl(),
      ),
    );
  }
}

class DeviceInfoPage extends StatefulWidget {
  final DeviceNativeDataSource dataSource;

  const DeviceInfoPage({
    super.key,
    required this.dataSource,
  });

  @override
  State<DeviceInfoPage> createState() => _DeviceInfoPageState();
}

class _DeviceInfoPageState extends State<DeviceInfoPage> {
  Map<String, dynamic>? _deviceInfo;
  String? _errorMessage;
  bool _isLoading = false;

  Future<void> _loadDeviceInfo() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final info = await widget.dataSource.getDeviceInfo();
      setState(() {
        _deviceInfo = info;
      });
    } on PlatformException catch (e) {
      setState(() {
        _errorMessage = 'Erro nativo (${e.code}): ${e.message}';
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Erro inesperado: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadDeviceInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DevicePulse'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _buildBody(),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isLoading ? null : _loadDeviceInfo,
        icon: const Icon(Icons.refresh),
        label: const Text('Atualizar'),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const CircularProgressIndicator();
    }

    if (_errorMessage != null) {
      return Text(
        _errorMessage!,
        textAlign: TextAlign.center,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }

    if (_deviceInfo == null) {
      return const Text('Nenhum dado disponível.');
    }

    final battery = _deviceInfo!['batteryLevel'];
    final model = _deviceInfo!['deviceModel'];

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
                Text(
                  'Modelo: $model',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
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
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}