import 'dart:async';

import 'package:device_pulse/features/telemetry/presentation/bloc/device_info_bloc.dart';
import 'package:device_pulse/features/telemetry/presentation/pages/device_info_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockDeviceInfoBloc extends Mock implements DeviceInfoBloc {}

void main() {
  late MockDeviceInfoBloc mockBloc;

  setUpAll(() {
    registerFallbackValue(const DeviceInfoRequested());
  });

  setUp(() {
    mockBloc = MockDeviceInfoBloc();
    when(() => mockBloc.stream).thenAnswer((_) => const Stream.empty());
    when(() => mockBloc.close()).thenAnswer((_) async {});
  });

  Widget buildSubject() {
    return MaterialApp(
      home: BlocProvider<DeviceInfoBloc>.value(
        value: mockBloc,
        child: const DeviceInfoPage(),
      ),
    );
  }

  group('DeviceInfoPage', () {
    testWidgets('exibe mensagem inicial quando o estado é DeviceInfoInitial',
        (tester) async {
      when(() => mockBloc.state).thenReturn(const DeviceInfoInitial());

      await tester.pumpWidget(buildSubject());

      expect(find.text('DevicePulse'), findsOneWidget);
      expect(find.text('Nenhum dado disponível.'), findsOneWidget);
      expect(find.text('Atualizar'), findsOneWidget);
    });

    testWidgets(
        'exibe CircularProgressIndicator e desabilita botão Atualizar em DeviceInfoLoading',
        (tester) async {
      when(() => mockBloc.state).thenReturn(const DeviceInfoLoading());

      await tester.pumpWidget(buildSubject());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      final fab = tester.widget<FloatingActionButton>(
        find.byType(FloatingActionButton),
      );
      expect(fab.onPressed, isNull);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();

      verifyNever(() => mockBloc.add(any()));
    });

    testWidgets('exibe mensagem de erro quando o estado é DeviceInfoFailure',
        (tester) async {
      const errorMessage = 'Erro nativo (UNAVAILABLE): sem permissão';
      when(() => mockBloc.state)
          .thenReturn(const DeviceInfoFailure(errorMessage));

      await tester.pumpWidget(buildSubject());

      expect(find.text(errorMessage), findsOneWidget);
    });

    testWidgets(
        'exibe modelo do dispositivo e nível de bateria quando o estado é DeviceInfoLoaded',
        (tester) async {
      when(() => mockBloc.state).thenReturn(
        const DeviceInfoLoaded({
          'deviceModel': 'Pixel 8',
          'batteryLevel': 85,
        }),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.byIcon(Icons.phone_android), findsOneWidget);
      expect(find.text('Modelo: Pixel 8'), findsOneWidget);
      expect(find.byIcon(Icons.battery_std), findsOneWidget);
      expect(find.text('Bateria: 85%'), findsOneWidget);
    });

    testWidgets(
        'exibe bateria indisponível (simulador) quando batteryLevel é -1',
        (tester) async {
      when(() => mockBloc.state).thenReturn(
        const DeviceInfoLoaded({
          'deviceModel': 'iPhone Simulator',
          'batteryLevel': -1,
        }),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text('Modelo: iPhone Simulator'), findsOneWidget);
      expect(find.text('Bateria: indisponível (simulador)'), findsOneWidget);
    });

    testWidgets(
        'dispara DeviceInfoRequested ao tocar no botão Atualizar',
        (tester) async {
      when(() => mockBloc.state).thenReturn(const DeviceInfoInitial());

      await tester.pumpWidget(buildSubject());

      await tester.tap(find.text('Atualizar'));
      await tester.pump();

      verify(
        () => mockBloc.add(any(that: isA<DeviceInfoRequested>())),
      ).called(1);
    });

    testWidgets(
        'atualiza a interface quando o stream do bloc emite novos estados',
        (tester) async {
      final controller = StreamController<DeviceInfoState>.broadcast();
      addTearDown(controller.close);

      when(() => mockBloc.state).thenReturn(const DeviceInfoInitial());
      when(() => mockBloc.stream).thenAnswer((_) => controller.stream);

      await tester.pumpWidget(buildSubject());
      expect(find.text('Nenhum dado disponível.'), findsOneWidget);

      when(() => mockBloc.state).thenReturn(const DeviceInfoLoading());
      controller.add(const DeviceInfoLoading());
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      const loadedState = DeviceInfoLoaded({
        'deviceModel': 'Galaxy S24',
        'batteryLevel': 92,
      });
      when(() => mockBloc.state).thenReturn(loadedState);
      controller.add(loadedState);
      await tester.pump();

      expect(find.text('Modelo: Galaxy S24'), findsOneWidget);
      expect(find.text('Bateria: 92%'), findsOneWidget);
    });
  });
}
