import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/component/question_an_sol_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeWorkEvaluationView extends StatelessWidget {
  const HomeWorkEvaluationView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = TestsAndDeliveryCubit.get(context);
    var model = cubit.getAssignmentDetailsEntities?.data?[0];

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomAppBar(
            mainTitleFontSize: 15,
            mainTitle: model?.title ?? "",
            leadingText: "الإختبارات",
            // customTitleWidth: 169.w,
            isCenterTitle: true,
            onLeadinTap: () => back(context),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                24.ph,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 80.w,
                            margin: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Text(
                              "بيانات الطالب",
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 12,
                                color: MainColors.grayTextColors,
                              ),
                            ),
                          ),
                          8.ph,
                          SizedBox(
                            width: 108.57.w,
                            child: Row(
                              children: [
                                ImageContainer(
                                  shape: BoxShape.circle,
                                  image:
                                      "https://hossam.mallahsoft.com/storage/client/instructor/1742280038.png",
                                  containerHeight: 24.h,
                                  containerWidth: 24.w,
                                ),
                                8.pw,
                                Expanded(
                                  child: Text(
                                    model?.user ?? "",
                                    style: MainTextStyle.boldTextStyle(
                                        fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      16.pw,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 80.w,
                            margin: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Text(
                              "إسم الإختبار",
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 12,
                                color: MainColors.grayTextColors,
                              ),
                            ),
                          ),
                          8.ph,
                          SizedBox(
                            child: Text(
                              model?.title ?? "",
                              style: MainTextStyle.boldTextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      )
                    ],
                  ).center(),
                ),
                44.ph,
                Text(
                  "الأسئلة و الإجابات",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ).symPadding(horizontal: 16.w),
                12.ph,
                QuestionAndSolutionContainer(
                  mark: model?.mark ?? "",
                  question: model?.text ?? "",
                ),
              ],
            ),
          ),
          8.ph,
          StudentsChangeItem(
            height: 75.h,
            allStudentLength: 4,
            currentStudent: 5,
            studentName: "محمود",
            containerColor: MainColors.formFieldgrayfillColor,
          ),
        ],
      ),
    );
  }
}
