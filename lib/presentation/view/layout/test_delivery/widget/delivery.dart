import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/get_user_assignment_model.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_and_delivery_screen_container_shimmer.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  @override
  void initState() {
    super.initState();
    // Move this after super.initState() to ensure context is properly initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      TestsAndDeliveryCubit.get(context).getUserAssignemt();
    });
  }

  @override
  Widget build(BuildContext context) {
    var cubit = TestsAndDeliveryCubit.get(context);

    return BlocBuilder<TestsAndDeliveryCubit, TestsAndDeliveryState>(
      bloc: cubit,
      builder: (context, state) {
        return _buildContent(cubit, state);
      },
    );
  }

  Widget _buildContent(
      TestsAndDeliveryCubit cubit, TestsAndDeliveryState state) {
    // Handle loading state
    if (cubit.getAssignmentsLoader) {
      return _buildLoadingState();
    }

    // Handle error state
    if (state is GetUserAssignmentErrorState) {
      return _buildErrorState(cubit, state.errorMessage);
    }

    // Handle empty state
    final assignments = cubit.getUserAssignmentEntities?.data;
    if (assignments == null || assignments.isEmpty) {
      return _buildEmptyState(cubit);
    }

    // Handle success state with data
    return _buildSuccessState(cubit, assignments);
  }

  Widget _buildLoadingState() {
    return SizedBox(
      height: 600.h,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return const TestAndDeliveryScreenContainerShimmer();
        },
        itemCount: 4,
        separatorBuilder: (context, index) => 10.ph,
      ),
    );
  }

  Widget _buildErrorState(TestsAndDeliveryCubit cubit, String? errorMessage) {
    return SizedBox(
      height: 400.h,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64.sp,
              color: Colors.red.shade400,
            ),
            16.ph,
            Text(
              'حدث خطأ أثناء تحميل التسليمات',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            8.ph,
            if (errorMessage != null)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Text(
                  errorMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            24.ph,
            ElevatedButton.icon(
              onPressed: () {
                cubit.getUserAssignemt();
              },
              icon: Icon(Icons.refresh, size: 18.sp),
              label: Text(
                'إعادة المحاولة',
                style: TextStyle(fontSize: 16.sp),
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(TestsAndDeliveryCubit cubit) {
    return SizedBox(
      height: 400.h,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 64.sp,
              color: Colors.grey.shade400,
            ),
            16.ph,
            Text(
              'لا توجد تسليمات متاحة',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            8.ph,
            Text(
              'لم يتم العثور على أي تسليمات في الوقت الحالي',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
              ),
            ),
            24.ph,
            ElevatedButton.icon(
              onPressed: () {
                cubit.getUserAssignemt();
              },
              icon: Icon(Icons.refresh, size: 18.sp),
              label: Text(
                'تحديث',
                style: TextStyle(fontSize: 16.sp),
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessState(TestsAndDeliveryCubit cubit, List assignments) {
    return RefreshIndicator(
      onRefresh: () async {
        cubit.getUserAssignemt();
      },
      child: ListView.separated(
        shrinkWrap: true,
        physics: const AlwaysScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final datum = assignments[index];
          return _buildAssignmentItem(cubit, datum);
        },
        itemCount: assignments.length,
        separatorBuilder: (context, index) => 10.ph,
      ),
    );
  }

  Widget _buildAssignmentItem(
      TestsAndDeliveryCubit cubit, GetUserAssignmentDatumModel datum) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          RoutePaths.homeworkEvaluationPath,
          arguments: {
            "cubit": cubit,
            "assignmentId": datum.id ?? 0,
          },
        );
      },
      borderRadius: BorderRadius.circular(12.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: TestAndDeliveryScreenContainer(
          containerChild: DeliveryContainerContentWidget(
            status: datum.status ?? "",
            titleText: datum.title ?? "",
            studentName: _getStudentDisplayName(datum),
          ),
        ),
      ),
    );
  }

  String _getStudentDisplayName(dynamic datum) {
    final numberOfUsers = datum?.numberOfUsers ?? 0;
    if (numberOfUsers > 1) {
      return "$numberOfUsers طلاب";
    }
    return datum?.userName ?? "غير محدد";
  }
}
