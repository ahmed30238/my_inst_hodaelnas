import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/question_specifications_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/publish_button.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromBeginning extends StatefulWidget {
  const CreateTestFromBeginning({
    super.key,
  });

  @override
  State<CreateTestFromBeginning> createState() =>
      _CreateTestFromBeginningState();
}

class _CreateTestFromBeginningState extends State<CreateTestFromBeginning> {
  @override
  void initState() {
    ProgramsCubit.get(context).getPrograms(
      isFilter: false,
      context: context
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.h),
        child: BlocBuilder<CreateTestFromBeginningCubit,
            CreatetestfrombeginningState>(
          builder: (context, state) => cubit.appBars(context)[cubit.pageIndex],
        ),
      ),
      body: BlocBuilder(
        bloc: cubit,
        builder: (context, state) {
          return Column(
            children: [
              //! Stepper
              BlocBuilder(
                bloc: cubit,
                builder: (context, state) {
                  return CustomStepper(
                    stepperBars: 4,
                    stepperIndex: cubit.stepperIndex,
                  );
                },
              ),
              Expanded(
                child: PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: createTestPageViewScreens(context: context).length,
                  onPageChanged: (value) {
                    cubit.pageChanged(value);
                  },
                  controller: cubit.pageController,
                  itemBuilder: (context, index) =>
                      createTestPageViewScreens(context: context)[index],
                ),
              ),

              if (cubit.pageIndex == 0) ...{
                8.ph,
                const PublishButton(),
              },
              32.ph,
            ],
          );
        },
      ),
    );
  }
}

List<Widget> createTestPageViewScreens({
  required BuildContext context,
}) {
  var cubit = CreateTestFromBeginningCubit.get(context);
  List<Widget> createTestPageViewScreens = [
    BlocBuilder<CreateTestFromBeginningCubit, CreatetestfrombeginningState>(
      bloc: cubit,
      builder: (context, state) {
        return cubit.createTestScreenList[cubit.stepperIndex];
      },
    ),
    const QuestionSpecificationsScreen(),
  ];
  return createTestPageViewScreens;
}
