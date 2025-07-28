import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ApprovedRequestsBody extends StatelessWidget {
  const ApprovedRequestsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        16.ph,
        Expanded(
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) => Container(
              height: 150.h,
              width: double.infinity,
              color: MainColors.red,
            ),
            separatorBuilder: (context, index) => 16.ph,
            itemCount: 8,
          ),
        ),
      ],
    );
  }
}
