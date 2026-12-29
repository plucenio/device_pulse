import 'package:device_pulse/features/telemetry/domain/usecases/get_current_device_info_usecase.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'device_info_event.dart';
part 'device_info_state.dart';

class DeviceInfoBloc extends Bloc<DeviceInfoEvent, DeviceInfoState> {
  final GetCurrentDeviceInfoUseCase _usecase;

  DeviceInfoBloc(this._usecase) : super(const DeviceInfoInitial()) {
    on<DeviceInfoRequested>(_onRequested);
  }

  Future<void> _onRequested(
    DeviceInfoRequested event,
    Emitter<DeviceInfoState> emit,
  ) async {
    emit(const DeviceInfoLoading());

    try {
      final info = await _usecase.call();
      emit(DeviceInfoLoaded(info));
    } on PlatformException catch (e) {
      emit(DeviceInfoFailure('Erro nativo (${e.code}): ${e.message}'));
    } catch (e) {
      emit(DeviceInfoFailure('Erro inesperado: $e'));
    }
  }
}
