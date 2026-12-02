abstract final class AppConfig {
  static const String env = String.fromEnvironment('ENV', defaultValue: 'dev');

  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );

  /// Bila true, Firebase memakai emulator lokal alih-alih layanan produksi.
  static const bool useEmulator = bool.fromEnvironment('USE_EMULATOR');

  /// Alamat komputer dari sudut pandang emulator Android.
  static const String emulatorHost = String.fromEnvironment(
    'EMULATOR_HOST',
    defaultValue: '10.0.2.2',
  );
}
