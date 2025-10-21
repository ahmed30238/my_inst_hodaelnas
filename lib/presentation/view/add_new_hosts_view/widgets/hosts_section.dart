import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'hosts_list.dart';

class HostsSection extends StatelessWidget {
  final HostsCubit cubit;
  final HostsState state;

  const HostsSection({
    super.key,
    required this.cubit,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MainColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: MainColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                  "اختر مضيف",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: MainColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
          Container(
            constraints: BoxConstraints(maxHeight: 160.h),
            child: HostsList(cubit: cubit, state: state),
          ),
        ],
      ),
    );
  }
}
