import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddNewHost extends StatefulWidget {
  const AddNewHost({super.key});

  @override
  State<AddNewHost> createState() => _AddNewHostState();
}

class _AddNewHostState extends State<AddNewHost> {
  @override
  void initState() {
    super.initState();
    // جلب قائمة الـ hosts عند تحميل الصفحة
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
                content: Text('تم إضافة الـ hosts بنجاح!'),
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
              // Header مع معلومات الاختيار
              _buildSelectionHeader(cubit),

              // محتوى الصفحة
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // قسم اختيار الـ Hosts
                      _buildHostsSection(cubit, state),

                      SizedBox(height: 24.h),

                      // قسم إضافة الروابط
                      _buildLinksSection(cubit),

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

  Widget _buildSelectionHeader(HostsCubit cubit) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: MainColors.primaryLight,
        border: Border(
          bottom: BorderSide(color: MainColors.borderPrimary, width: 1.w),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildInfoChip(
            icon: Icons.dns_outlined,
            label: "Hosts المختارة",
            count: cubit.selectedHostsCount,
            color: MainColors.primary,
          ),
          _buildInfoChip(
            icon: Icons.link,
            label: "الروابط المضافة",
            count: cubit.linksCount,
            color: MainColors.accent,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required int count,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: MainColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: MainColors.outline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16.sp, color: color),
          SizedBox(width: 6.w),
          Text(
            "$count",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              color: MainColors.onSurfaceVariant,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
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
                  "اختر الـ Hosts المطلوبة",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: MainColors.onSurface,
                  ),
                ),
                Spacer(),
                if (cubit.selectedHostsCount > 0)
                  TextButton.icon(
                    onPressed: () => cubit.clearHostSelection(),
                    icon: Icon(Icons.clear_all, size: 16.sp),
                    label: Text("مسح الكل"),
                    style: TextButton.styleFrom(
                      foregroundColor: MainColors.error,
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
                color: isSelected ? MainColors.primary : MainColors.surface,
                border: Border.all(
                  color: isSelected ? MainColors.primary : MainColors.outline,
                  width: 2.w,
                ),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: isSelected
                  ? Icon(Icons.check, color: MainColors.onPrimary, size: 16.sp)
                  : null,
            ),
            title: Text(
              host.title ?? 'Unknown Host',
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? MainColors.primary : MainColors.onSurface,
              ),
            ),
            subtitle: Text(
              'ID: ${host.id}',
              style: TextStyle(
                color: MainColors.onSurfaceVariant,
                fontSize: 12.sp,
              ),
            ),
            onTap: () => cubit.toggleHostSelection(host.id ?? 0),
          ),
        );
      },
    );
  }

  Widget _buildLinksSection(HostsCubit cubit) {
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
                  "إضافة الروابط",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: MainColors.onSurface,
                  ),
                ),
                Spacer(),
                if (cubit.linksCount > 0)
                  TextButton.icon(
                    onPressed: () => cubit.clearLinks(),
                    icon: Icon(Icons.clear_all, size: 16.sp),
                    label: Text("مسح الكل"),
                    style: TextButton.styleFrom(
                      foregroundColor: MainColors.error,
                    ),
                  ),
              ],
            ),
          ),

          // Input Field
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: cubit.linkController,
                    decoration: InputDecoration(
                      labelText: 'أدخل الرابط',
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
                    onSubmitted: (value) => cubit.addToLinks(),
                  ),
                ),
                SizedBox(width: 12.w),
                ElevatedButton(
                  onPressed: () => cubit.addToLinks(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MainColors.accent,
                    foregroundColor: MainColors.onPrimary,
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text('إضافة'),
                ),
              ],
            ),
          ),

          // Links List
          if (cubit.links.isNotEmpty)
            Container(
              constraints: BoxConstraints(maxHeight: 200.h),
              child: ListView.builder(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
                itemCount: cubit.links.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: MainColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: MainColors.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.link, color: MainColors.accent, size: 16.sp),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            cubit.links[index],
                            style: TextStyle(color: MainColors.onSurface),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          onPressed: () => cubit.removeLink(index),
                          icon: Icon(
                            Icons.close,
                            color: MainColors.error,
                            size: 20.sp,
                          ),
                          constraints: BoxConstraints(
                            minWidth: 32.w,
                            minHeight: 32.h,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

          if (cubit.links.isEmpty)
            Container(
              padding: EdgeInsets.all(24.w),
              child: Column(
                children: [
                  Icon(Icons.link_off, color: MainColors.muted, size: 32.sp),
                  SizedBox(height: 8.h),
                  Text(
                    'لا توجد روابط مضافة',
                    style: TextStyle(color: MainColors.muted),
                  ),
                ],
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

        return Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: MainColors.surface,
            border: Border(top: BorderSide(color: MainColors.outline)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!cubit.canSubmit)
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
                          cubit.selectedHostsCount == 0
                              ? 'يرجى اختيار host واحد على الأقل'
                              : 'يرجى إضافة رابط واحد على الأقل',
                          style: TextStyle(
                            color: MainColors.warning,
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: CustomElevatedButton(
                  text: "",
                  onPressed: isLoading || !cubit.canSubmit
                      ? () {}
                      : () => cubit.addInstructorNewHosts(context),
                  color: cubit.canSubmit
                      ? MainColors.primary
                      : MainColors.muted,
                  foregroundColor: cubit.canSubmit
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
                      Text('جارٍ الإرسال...'),
                    ],
                  )
                      : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.send),
                      SizedBox(width: 8.w),
                      Text(
                        'إرسال (${cubit.selectedHostsCount} hosts، ${cubit.linksCount} links)',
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