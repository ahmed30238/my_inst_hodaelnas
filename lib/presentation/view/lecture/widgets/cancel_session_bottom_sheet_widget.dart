import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/cancel_reason_item.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CancelSessionBottomSheetWidget extends StatelessWidget {
  const CancelSessionBottomSheetWidget({
    super.key,
    required this.cubit,
  });

  final LectureCubit cubit;

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheetDesign(
      radius: 16.r,
      height: 405.h,
      widget: Column(
        children: [
          24.ph,
          Text(
            "ماهو سبب الالغاء",
            style: MainTextStyle.boldTextStyle(
              fontSize: 14,
            ),
          ),
          20.ph,
          Expanded(
            child: BlocBuilder(
              bloc: cubit,
              builder: (context, state) =>
                  ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                ),
                itemBuilder: (context, index) {
                  var reason = cubit
                      .getCancelSessionReasonEntities
                      ?.data?[index];
                  return CancelReasonItem(
                    isSelected: index ==
                        cubit.cancelReasonIndex,
                    onTap: () {
                      cubit.changeCancelReasonIndex(
                        index,
                      );
                    },
                    reason: reason?.title ?? "",
                  );
                },
                separatorBuilder: (context, index) =>
                    16.ph,
                itemCount: cubit
                        .getCancelSessionReasonEntities
                        ?.data
                        ?.length ??
                    -1,
              ),
            ),
          ),
          CustomElevatedButton(
            text: "تقديم طلب",
            radius: 16.r,
            onPressed: () {
              cubit.postCancelSession();
              back(context);
            },
            color: MainColors.blueTextColor,
            width: 343.w,
            height: 48.h,
          ),
          32.ph,
        ],
      ),
    );
  }
}