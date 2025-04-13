import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubmitQuizSpecificatiobBtn extends StatelessWidget {
  const SubmitQuizSpecificatiobBtn({
    super.key,
    required this.cubit,
  });

  final CreateNewTestCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: BlocBuilder(
        bloc: cubit,
        builder: (context, state) {
          return CustomElevatedButton(
            elevatedButtonWidth: 343.w,
            elevatedButtonheight: 48.h,
            text: "إختيار",
            onPressed: cubit.postQuizLoader
                ? () {}
                : () async {
                    if (cubit.questionsSpecificationsForm.currentState!
                        .validate()) {
                      await cubit.postQuiz();
                      cubit.clearControllers();
                      // ignore: use_build_context_synchronously
                      CreateNewTestCubit.get(context).incrementStepperIndex();
                    }
                  },
            color: MainColors.blueTextColor,
            radius: 16.r,
            child: cubit.postQuizLoader
                ? const CircularProgressIndicator.adaptive()
                : null,
          );
        },
      ),
    );
  }
}
