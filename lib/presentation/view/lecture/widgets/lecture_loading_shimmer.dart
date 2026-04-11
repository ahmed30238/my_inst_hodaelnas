import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class LectureLoadingShimmer extends StatelessWidget {
  final bool isStartedSession;

  const LectureLoadingShimmer({
    super.key,
    this.isStartedSession = true,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFe8e8e8),
      highlightColor: const Color(0xFFF8F8F8),
      period: const Duration(milliseconds: 1200),
      direction: ShimmerDirection.rtl,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              10.ph,
              _buildSessionDataShimmer(),
              24.ph,
              _buildTimeAndLinkShimmer(),
              16.ph,
              _buildButtonsShimmer(),
              20.ph,
              _buildStudentSelectorShimmer(),
              1.ph,
              _buildTabBarShimmer(),
              8.ph,
              _buildTabContentShimmer(),
              8.ph,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSessionDataShimmer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _shimmerBox(width: 90.w, height: 70.h, radius: 8.r),
        12.pw,
        _shimmerBox(width: 90.w, height: 70.h, radius: 8.r),
        12.pw,
        _shimmerBox(width: 90.w, height: 70.h, radius: 8.r),
      ],
    );
  }

  Widget _buildTimeAndLinkShimmer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _shimmerBox(width: 160.w, height: 70.h, radius: 10.r),
        16.pw,
        _shimmerBox(width: 100.w, height: 70.h, radius: 10.r),
      ],
    );
  }

  Widget _buildButtonsShimmer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _shimmerBox(width: 140.w, height: 44.h, radius: 22.r),
        12.pw,
        _shimmerBox(width: 140.w, height: 44.h, radius: 22.r),
      ],
    );
  }

  Widget _buildStudentSelectorShimmer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _shimmerCircle(size: 36.r),
        12.pw,
        _shimmerBox(width: 120.w, height: 20.h, radius: 4.r),
        12.pw,
        _shimmerCircle(size: 36.r),
      ],
    );
  }

  Widget _buildTabBarShimmer() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          isStartedSession ? 7 : 6,
          (index) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: _shimmerBox(width: 60.w, height: 24.h, radius: 4.r),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContentShimmer() {
    return Container(
      height: 350.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(12.w),
        itemBuilder: (context, index) => _buildListItemShimmer(),
        separatorBuilder: (context, index) => 8.ph,
        itemCount: 4,
      ),
    );
  }

  Widget _buildListItemShimmer() {
    return Row(
      children: [
        _shimmerBox(width: 40.r, height: 40.r, radius: 6.r),
        12.pw,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _shimmerBox(width: 150.w, height: 12.h, radius: 4.r),
              6.ph,
              _shimmerBox(width: 80.w, height: 10.h, radius: 4.r),
            ],
          ),
        ),
        _shimmerBox(width: 40.w, height: 20.h, radius: 4.r),
      ],
    );
  }

  Widget _shimmerBox({
    required double width,
    required double height,
    required double radius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  Widget _shimmerCircle({required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}

class LectureInitialShimmer extends StatelessWidget {
  const LectureInitialShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFe8e8e8),
      highlightColor: const Color(0xFFF8F8F8),
      period: const Duration(milliseconds: 1200),
      child: Column(
        children: [
          10.ph,
          _buildSessionDataContainer(),
          24.ph,
          _buildContentRow(),
          24.ph,
          _buildContentRow(),
          24.ph,
          _buildFullWidthRow(),
          24.ph,
          _buildFullWidthRow(),
          24.ph,
          _buildFullWidthRow(),
        ],
      ),
    );
  }

  Widget _buildSessionDataContainer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 90.w,
          height: 70.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        12.pw,
        Container(
          width: 90.w,
          height: 70.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        12.pw,
        Container(
          width: 90.w,
          height: 70.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ],
    );
  }

  Widget _buildContentRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 160.w,
            height: 70.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          16.pw,
          Container(
            width: 100.w,
            height: 70.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFullWidthRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        width: double.infinity,
        height: 44.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22.r),
        ),
      ),
    );
  }
}