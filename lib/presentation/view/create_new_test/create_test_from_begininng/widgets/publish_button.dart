import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../controller/create_new_test/create_new_test_state.dart';
import '../../../../controller/create_test_from_begininng/createtestfrombeginning_state.dart';

class PublishButton extends StatelessWidget {
  const PublishButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      CreateTestFromBeginningCubit,
      CreatetestfrombeginningState
    >(
      builder: (context, state) {
        final cubit = context.read<CreateTestFromBeginningCubit>();
        final createNewTestCubit = context.read<CreateNewTestCubit>();

        return BlocSelector<CreateNewTestCubit, CreateNewTestState, bool>(
          selector: (state) => createNewTestCubit.assignUsersToQuizLoader,
          builder: (context, assignUsersToQuizLoader) {
            final bool isLoading =
                cubit.postQuestionLoader || assignUsersToQuizLoader;

            final String buttonText = switch (cubit.stepperIndex) {
              1 => "بدء وضع الأسئلة",
              2 => "نشر الأسئلة",
              _ => "اختيار الطلاب",
            };

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomElevatedButton(
                width: 343.w,
                height: 48.h,
                radius: 16.r,
                color: MainColors.primary,
                text: buttonText,
                onPressed: isLoading
                    ? null
                    : () async => await cubit.handleStepperAction(context),
                child: isLoading
                    ? const CircularProgressIndicator.adaptive()
                    : null,
              ),
            );
          },
        );
      },
    );
  }
}
