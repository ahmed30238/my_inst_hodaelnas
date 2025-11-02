import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class CrashlyticsService {
  final FirebaseCrashlytics _crashlytics;

  CrashlyticsService(this._crashlytics);

  void log(String message) {
    _crashlytics.log(message);
  }

  Future<void> recordError(
    dynamic error,
    StackTrace stack, {
    bool fatal = false,
  }) async {
    await _crashlytics.recordError(error, stack, fatal: fatal);
  }

  Future<void> testCrash() async {
    throw StateError("Test crash triggered by CrashlyticsService.");
  }
}
