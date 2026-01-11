class NetworkConfig {
  static const int maxRetries = 5;
  static const Duration retryInitialDelay = Duration(seconds: 1);
  static const Duration retryMaxDelay = Duration(seconds: 5);
}
