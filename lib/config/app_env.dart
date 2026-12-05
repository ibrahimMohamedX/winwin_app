abstract final class AppEnv {
  static const String appName = 'WinWin';

  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://example.com/',
  );
}
