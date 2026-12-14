class AppConfig {
  // Default fallback (local dev)
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://35.207.232.66:3000/api',
    //defaultValue: 'http://localhost:3000/api',
  );
}
