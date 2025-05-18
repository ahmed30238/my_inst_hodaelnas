import 'package:eazifly/presentation/controller/crash_test_controller/crashtest_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OurCommunity extends StatelessWidget {
  const OurCommunity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () => context.read<CrashtestCubit>().triggerTestCrash(),
            child: const Text("Trigger Fatal Crash"),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () =>
                context.read<CrashtestCubit>().simulateNonFatalError(),
            child: const Text("Log Non-Fatal Error"),
          ),
        ],
      ),
    );
  }
}
