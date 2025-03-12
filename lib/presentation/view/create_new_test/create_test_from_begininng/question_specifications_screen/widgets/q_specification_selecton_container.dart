import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/widgets/q_type_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionSpecificationSelectionContainer extends StatelessWidget {
  final String title;
  final int myIndex;
  final List<String> label;
  final double? areaHeight;
  final bool? isSelected;
  final double? titleWidth;
  const QuestionSpecificationSelectionContainer({
    super.key,
    required this.title,
    required this.label,
    required this.myIndex,
    this.isSelected,
    this.areaHeight,
    this.titleWidth,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextedContainer(
            text: title,
            height: 29.h,
            width: titleWidth ?? 136.w,
            customBorderRadius: BorderRadius.only(
              topRight: Radius.circular(8.r),
              topLeft: Radius.circular(8.r),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          height: areaHeight ?? 192.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: MainColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              bottomRight: Radius.circular(16.r),
              bottomLeft: Radius.circular(16.r),
            ),
          ),
          child: BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Column(children: [
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      bool isDificultyLevelSelected =
                          index == cubit.difficultyRateIndex;
                      bool isQTypeSelected = index == cubit.qTypeIndex;
                      return InkWell(
                        onTap: () => myIndex == 0
                            ? cubit.changeQTypeIndex(index)
                            : cubit.changeDifficultyRateIndex(index),
                        child: ChooseLabelContainer(
                          isSelected: myIndex == 0
                              ? isQTypeSelected
                              : isDificultyLevelSelected,
                          label: label[index],
                        ),
                      );
                    },
                    itemCount: label.length,
                    separatorBuilder: (context, index) => 8.ph,
                    // (index) {

                    // },
                  ),
                ]),
              );
            },
          ),
        ),
      ],
    );
  }
}
