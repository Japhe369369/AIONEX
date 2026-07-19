class AppConfig {
  static const String appName = 'AIONEX';
  static const String version = '1.0.0';
  
  // API Configuration
  static const String apiBaseUrl = 'https://api.aionex.com';
  static const String apiVersion = 'v1';
  
  // Feature Flags
  static const bool enableBiometrics = true;
  static const bool enableOfflineMode = true;
  static const bool enablePushNotifications = true;
  static const bool enableAI = true;
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheDuration = Duration(minutes: 15);
}
