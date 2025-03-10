import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/create_test_from_qbank.dart';
import 'package:eazifly/presentation/view/notification/widgets/notification_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class DifficultyLevelWidget extends StatelessWidget {
  const DifficultyLevelWidget({
    super.key,
    required this.cubit,
  });

  final CreateNewTestCubit cubit;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          var isSelected = index == cubit.hardAverageIndex;
          return InkWell(
            onTap: () => cubit.changeHardAverageIndex(index),
            child: TextedContainer(
              containerColor:
                  isSelected ? MainColors.lightblue : Colors.white,
              borderWidth: isSelected ? 0 : 1.w,
              borderColor: isSelected
                  ? MainColors.transparentColor
                  : MainColors.formFieldGrayBorderColor,
              textColor: isSelected ? null : MainColors.blackText,
              constraints: BoxConstraints(
                minWidth: 70.w,
                maxHeight: 45.h,
              ),
              text: hardAverage[index],
            ),
          );
        },
        separatorBuilder: (context, index) => 8.pw,
        itemCount: hardAverage.length,
      ),
    );
  }
}