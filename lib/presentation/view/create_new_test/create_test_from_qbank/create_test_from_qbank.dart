import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromQuestionsBank extends StatefulWidget {
  const CreateTestFromQuestionsBank({super.key});

  @override
  State<CreateTestFromQuestionsBank> createState() =>
      _CreateTestFromQuestionsBankState();
}

class _CreateTestFromQuestionsBankState
    extends State<CreateTestFromQuestionsBank> {
  @override
  void initState() {
    ProgramsCubit.get(context).getPrograms(
      isFilter: false
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreateNewTestCubit.get(context);
    return Scaffold(
      backgroundColor: MainColors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomAppBar(
            leadingCustomWidth: 105.w,
            isCenterTitle: true,
            mainTitle: qBankAppBarModelList[cubit.stepperIndex].mainTitle,
            leadingText: qBankAppBarModelList[cubit.stepperIndex].leadingTitle,
            leadingIcon: Icons.arrow_back_ios,
            onLeadinTap: cubit.stepperIndex > 1
                ? () => cubit.decrementStepperIndex()
                : () => Navigator.pop(context),
          ),
        ),
      ),
      body: Column(
        children: [
          8.ph,
          BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
            builder: (context, state) {
              return CustomStepper(
                stepperBars: 4,
                stepperIndex: cubit.stepperIndex,
              );
            },
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => Expanded(
              child: cubit.screens[cubit.stepperIndex],
            ),
          ),
        ],
      ),
    );
  }
}

var hardAverage = [
  "سهل جدا",
  "سهل",
  "متوسط",
  "صعب ",
  "صعب جدا",
];
