import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HostsList extends StatelessWidget {
  final HostsCubit cubit;
  final HostsState state;

  const HostsList({super.key, required this.cubit, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state is ShowAllHostsLoadingState || cubit.showAllHostsLoader) {
      return SizedBox(
        height: 150.h,
        child: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(MainColors.primary),
          ),
        ),
      );
    }

    if (state is ShowAllHostsErrorState) {
      return _errorWidget(context);
    }

    if (cubit.showAllHostsEntities?.data?.isEmpty ?? true) {
      return _emptyWidget();
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: cubit.showAllHostsEntities?.data?.length ?? 0,
      itemBuilder: (context, index) {
        final host = cubit.showAllHostsEntities!.data![index];
        final isSelected = cubit.isHostSelected(host.id ?? 0);

        return Container(
          margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: isSelected ? MainColors.primaryLight : MainColors.surface,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: isSelected ? MainColors.primary : MainColors.outline,
              width: isSelected ? 2.w : 1.w,
            ),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 4.h,
            ),
            leading: Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                color: isSelected ? MainColors.primary : Colors.transparent,
                border: Border.all(
                  color: isSelected ? MainColors.primary : MainColors.outline,
                  width: 2.w,
                ),
                shape: BoxShape.circle,
              ),
              child: isSelected
                  ? Icon(Icons.check, color: MainColors.onPrimary, size: 16.sp)
                  : null,
            ),
            title: Text(
              host.title ?? 'Unknown Host',
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: isSelected ? MainColors.primary : MainColors.onSurface,
              ),
            ),
            trailing: isSelected
                ? Icon(Icons.radio_button_checked, color: MainColors.primary)
                : Icon(Icons.radio_button_unchecked, color: MainColors.outline),
            onTap: () => cubit.selectHost(host.id ?? 0),
          ),
        );
      },
    );
  }

  Widget _errorWidget(BuildContext context) {
    final errorState = state as ShowAllHostsErrorState;
    return Container(
      padding: EdgeInsets.all(24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: MainColors.error, size: 48.sp),
          SizedBox(height: 12.h),
          Text(
            'حدث خطأ في تحميل البيانات',
            style: TextStyle(
              color: MainColors.error,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            errorState.errorMessage,
            textAlign: TextAlign.center,
            style: TextStyle(color: MainColors.muted),
          ),
          SizedBox(height: 16.h),
          ElevatedButton.icon(
            onPressed: () => cubit.showAllHosts(),
            icon: Icon(Icons.refresh),
            label: Text('إعادة المحاولة'),
            style: ElevatedButton.styleFrom(
              backgroundColor: MainColors.primary,
              foregroundColor: MainColors.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyWidget() {
    return Container(
      padding: EdgeInsets.all(24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_outlined, color: MainColors.muted, size: 48.sp),
          SizedBox(height: 12.h),
          Text(
            'لا توجد مضيف متاحة',
            style: TextStyle(color: MainColors.muted, fontSize: 16.sp),
          ),
        ],
      ),
    );
  }
}
