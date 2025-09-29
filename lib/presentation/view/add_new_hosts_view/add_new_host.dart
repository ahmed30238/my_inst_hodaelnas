import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/text_styles.dart/styles.dart';

class AddNewHost extends StatefulWidget {
  const AddNewHost({super.key});

  @override
  State<AddNewHost> createState() => _AddNewHostState();
}

class _AddNewHostState extends State<AddNewHost> {
  @override
  void initState() {
    super.initState();
    context.read<HostsCubit>().showAllHosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.background,
      appBar: CustomAppBar(
        mainTitle: "إضافة Host جديد",
        leadingText: "رجوع",
        onLeadinTap: () => back(context),
        isCenterTitle: true,
      ),
      body: BlocConsumer<HostsCubit, HostsState>(
        listener: (context, state) {
          if (state is AddInstructorNewHostsSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('تم إضافة الـ host بنجاح!'),
                backgroundColor: MainColors.success,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.pop(context);
          } else if (state is AddInstructorNewHostsErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: MainColors.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<HostsCubit>();

          return Column(
            children: [
              // محتوى الصفحة
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // قسم اختيار الـ Host
                      _buildHostsSection(cubit, state),

                      SizedBox(height: 24.h),

                      // قسم إدخال الرابط
                      _buildLinkSection(cubit),

                      SizedBox(height: 100.h), // مساحة للزر السفلي
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: _buildBottomSubmitButton(),
    );
  }

  Widget _buildHostsSection(HostsCubit cubit, HostsState state) {
    return Container(
      decoration: BoxDecoration(
        color: MainColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: MainColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: MainColors.surfaceVariant,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.dns_outlined, color: MainColors.primary),
                SizedBox(width: 8.w),
                Text(
                  "اختر Host",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: MainColors.onSurface,
                  ),
                ),
              ],
            ),
          ),

          // Content
          Container(
            constraints: BoxConstraints(maxHeight: 300.h),
            child: _buildHostsList(cubit, state),
          ),
        ],
      ),
    );
  }

  Widget _buildHostsList(HostsCubit cubit, HostsState state) {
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
              state.errorMessage,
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

    if (cubit.showAllHostsEntities?.data?.isEmpty ?? true) {
      return Container(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, color: MainColors.muted, size: 48.sp),
            SizedBox(height: 12.h),
            Text(
              'لا توجد hosts متاحة',
              style: TextStyle(color: MainColors.muted, fontSize: 16.sp),
            ),
          ],
        ),
      );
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
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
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
                // fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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

  Widget _buildLinkSection(HostsCubit cubit) {
    return Container(
      decoration: BoxDecoration(
        color: MainColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: MainColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: MainColors.surfaceVariant,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.link, color: MainColors.accent),
                SizedBox(width: 8.w),
                Text(
                  "أدخل الرابط",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: MainColors.onSurface,
                  ),
                ),
              ],
            ),
          ),

          // Input Field
          Padding(
            padding: EdgeInsets.all(16.w),
            child: TextField(
              controller: cubit.linkController,
              decoration: InputDecoration(
                labelText: 'الرابط',
                hintText: 'https://example.com',
                prefixIcon: Icon(Icons.link, color: MainColors.accent),
                filled: true,
                fillColor: MainColors.inputFill,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: MainColors.outline),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: MainColors.outline),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    color: MainColors.primary,
                    width: 2.w,
                  ),
                ),
              ),
              onChanged: (value) {
                // تحديث الحالة عند تغيير النص
                setState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSubmitButton() {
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
              // رسالة تنبيه إذا لم يتم استيفاء الشروط
              if (!canSubmit)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
                  margin: EdgeInsets.only(bottom: 12.h),
                  decoration: BoxDecoration(
                    color: MainColors.warning.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: MainColors.warning.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: MainColors.warning,
                        size: 16.sp,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          !hasSelectedHost && !hasLink
                              ? 'يجب اختيار Host وإدخال الرابط'
                              : !hasSelectedHost
                              ? 'يجب اختيار Host'
                              : 'يجب إدخال الرابط',
                          style: TextStyle(
                            color: MainColors.warning,
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // زر الإرسال
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: CustomElevatedButton(
                  text: "",
                  onPressed: isLoading || !canSubmit
                      ? () {}
                      : () {
                    // إضافة الرابط أولاً ثم الإرسال
                    if (cubit.linkController.text.trim().isNotEmpty) {
                      cubit.addLink();
                    }
                    cubit.addInstructorNewHost(context);
                  },
                  color: canSubmit
                      ? MainColors.primary
                      : MainColors.muted,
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
}