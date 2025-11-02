import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HostsCubit, HostsState>(
      builder: (context, state) {
        final cubit = context.read<HostsCubit>();
        final isLoading =
            state is AddInstructorNewHostsLoadingState ||
            cubit.addInstructorNewHostsLoader;

        final hasSelectedHost = cubit.hasSelectedHost;
        final hasLink = cubit.linkController.text.trim().isNotEmpty;
        final canSubmit = hasSelectedHost && hasLink;

        return Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: MainColors.surface,
            border: Border(top: BorderSide(color: MainColors.outline)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!canSubmit) _warningMessage(hasSelectedHost, hasLink),
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: CustomElevatedButton(
                  text: "",
                  onPressed: isLoading || !canSubmit
                      ? () {}
                      : () {
                          if (cubit.linkController.text.trim().isNotEmpty) {
                            cubit.addLink();
                          }
                          cubit.addInstructorNewHost(context);
                        },
                  color: canSubmit ? MainColors.primary : MainColors.muted,
                  foregroundColor: canSubmit
                      ? MainColors.onPrimary
                      : MainColors.surface,
                  disabledBackgroundColor: MainColors.muted,
                  disabledForegroundColor: MainColors.surface,
                  radius: 12.r,
                  child: isLoading
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20.w,
                              height: 20.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  MainColors.onPrimary,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Text('جارِ الإرسال...'),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.send),
                            SizedBox(width: 8.w),
                            Text(
                              'إرسال',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _warningMessage(bool hasSelectedHost, bool hasLink) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: MainColors.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: MainColors.warning.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: MainColors.warning, size: 16.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              !hasSelectedHost && !hasLink
                  ? 'يجب اختيار مضيف وإدخال الرابط'
                  : !hasSelectedHost
                  ? 'يجب اختيار مضيف'
                  : 'يجب إدخال الرابط',
              style: TextStyle(color: MainColors.warning, fontSize: 12.sp),
            ),
          ),
        ],
      ),
    );
  }
}
