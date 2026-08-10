class Env {
  static const String baseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.mock.local/v1');
  static const bool isMock = bool.fromEnvironment('USE_MOCKS', defaultValue: true);
}