import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryType extends StatelessWidget {
  final bool isSelected;
  const CategoryType({
    super.key,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ImprovementCubit, ImprovementState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? MainColors.lightblue : MainColors.white,
              borderRadius: BorderRadius.circular(8.r),
            ),
            height: 42.h,
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                ),
                child: Text(
                  'تصنيف حسب',
                  textAlign: TextAlign.right,
                  style: MainTextStyle.boldTextStyle(
                    color: isSelected
                        ? MainColors.blueTextColor
                        : MainColors.blackText,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
