import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LinkSection extends StatelessWidget {
  final HostsCubit cubit;

  const LinkSection({super.key, required this.cubit});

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
                  borderSide: BorderSide(color: MainColors.primary, width: 2.w),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
