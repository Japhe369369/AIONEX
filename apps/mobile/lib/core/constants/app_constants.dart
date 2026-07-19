/// App Constants
class AppConstants {
  static const String appName = 'AIONEX';
  static const String appVersion = '1.0.0';
  static const String appEnvironment = 'development';
  
  // API Constants
  static const String apiBaseUrl = 'https://api.aionex.com';
  static const String apiVersion = 'v1';
  
  // Feature Flags
  static const bool enableAI = true;
  static const bool enableBiometrics = true;
  static const bool enableOfflineMode = true;
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheDuration = Duration(minutes: 15);
}
