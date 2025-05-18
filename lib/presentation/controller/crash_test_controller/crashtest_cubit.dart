import 'package:eazifly/core/general_failure/crashlytics_services.dart';
import 'package:eazifly/presentation/controller/crash_test_controller/crashtest_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CrashtestCubit extends Cubit<CrashtestState> {
  CrashtestCubit(this.crashlytics) : super(CrashtestInitial());
  static CrashtestCubit get(context) => BlocProvider.of(context);

  final CrashlyticsService crashlytics;

  void triggerTestCrash() {
    crashlytics.testCrash();
  }

  void simulateNonFatalError() {
    try {
      throw Exception("Simulated non-fatal error");
    } catch (e, stack) {
      crashlytics.recordError(e, stack, fatal: false);
    }
  }
}
