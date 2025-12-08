import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
class BtnShimmer extends StatelessWidget {
  const BtnShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 48.h, width: 343.w, child: const ShimmerWidget());
  }
}