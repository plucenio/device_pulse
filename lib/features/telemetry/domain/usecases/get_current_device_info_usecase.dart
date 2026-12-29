class GetCurrentDeviceInfoUseCase {

  const GetCurrentDeviceInfoUseCase();

  Future<Map<String, dynamic>> call() { 
    //return repository.getDeviceInfo();
    return Future.value(
      {
        'deviceName': 'Pixel 4',
        'deviceModel': 'Pixel 4',
        'osVersion': 'Android 11',
        'appVersion': '1.0.0',
      }
    );
  }
}