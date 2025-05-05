import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureReportView extends StatelessWidget {
  const LectureReportView({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = LecturereportCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "تقرير المعلم عن المحاضرة",
        leadingText: "عودة",
        onLeadinTap: () => cubit.decrementStepperIndex(context),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        children: [
          8.ph,
          BlocConsumer<LecturereportCubit, LecturereportState>(
            listener: (context, state) {},
            builder: (context, state) {
              return CustomStepper(
                stepperIndex: cubit.stepperIndex,
                stepperBars: 3,
                centerItemPadding: 8.w,
                rowAlignment: MainAxisAlignment.center,
              );
            },
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => SizedBox(
              height: 700.h,
              child: cubit.bodiesList[cubit.stepperIndex],
            ),
          ),
        ],
      ),
    );
  }
}
