import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EndSessionDialog extends StatelessWidget {
  final int sessionId;

  const EndSessionDialog({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
      elevation: 8,
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              MainColors.primary.withValues(alpha: 0.02),
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // أيقونة تحذيرية مع دائرة خلفية
            Container(
              width: 70.w,
              height: 70.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: MainColors.error.withValues(alpha: 0.1),
                border: Border.all(
                  color: MainColors.error.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.warning_rounded,
                color: MainColors.error,
                size: 40.sp,
              ),
            ),

            SizedBox(height: 20.h),

            // العنوان
            Text(
              'تأكيد الإنهاء',
              style: MainTextStyle.mediumTextStyle(
                fontSize: 20,
                color: MainColors.primary,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 12.h),

            // النص التوضيحي
            Text(
              'هل أنت متأكد من إنهاء المحاضرة؟\nلن تتمكن من التراجع عن هذا الإجراء',
              style: MainTextStyle.mediumTextStyle(
                fontSize: 14,
                color: MainColors.onSurface,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 28.h),

            // الأزرار
            Row(
              children: [
                // زر الإلغاء
                Expanded(
                  child: Container(
                    height: 48.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: MainColors.primary.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: TextButton(
                      onPressed: () {
                        back(context);
                      },
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        'إلغاء',
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 15,
                          color: MainColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 12.w),

                // زر التأكيد
                Expanded(
                  child: CustomElevatedButton(
                    onPressed: () {
                      context.read<HomePageCubit>().changeSessionStatus(
                        sessionId: sessionId,
                        status: LectureStatesEnum.ended.requestValue,
                      );
                      back(context);
                    },
                    radius: 12.r,
                    textColor: Colors.white,
                    color: MainColors.error,
                    text: 'تأكيد الإنهاء',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}