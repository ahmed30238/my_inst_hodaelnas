import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowTextLoader extends StatelessWidget {
  const RowTextLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 33.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ...List.generate(
              4,
              (index) => SizedBox(
                height: 20.h,
                width: 76.75.w,
                child: const Center(
                  child: ShimmerWidget(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
