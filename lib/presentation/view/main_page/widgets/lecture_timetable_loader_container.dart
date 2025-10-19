import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/main_page/widgets/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureTimeTableShimmer extends StatelessWidget {
  const LectureTimeTableShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400.h,
      width: 375.w,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) =>
            const LectureTimeTableLoaderContainer(),
        separatorBuilder: (context, index) => 10.ph,
        itemCount: 4,
      ),
    );
  }
}

class LectureTimeTableLoaderContainer extends StatelessWidget {
  const LectureTimeTableLoaderContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 45.w,
          height: 20.h,
          child: const ShimmerWidget(),
        ),
        4.pw,
        SizedBox(
          height: 98.h,
          width: 3.w,
          child: const ShimmerWidget(),
        ),
        Container(
          height: 114.h,
          width: 305.w,
          // color: ,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              bottomLeft: Radius.circular(10.r),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      right: 4.w,
                    ),
                    child: SizedBox(
                      width: 200.w,
                      height: 20.h,
                      child: const ShimmerWidget(),
                    ),
                  ),
                  SizedBox(
                      width: 80.w, height: 20.h, child: const ShimmerWidget()),
                ],
              ),
              8.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  lectureTextList(context).length,
                  (index) => Column(
                    children: [
                      SizedBox(
                        width: 80.w,
                        height: 20.h,
                        child: const ShimmerWidget(),
                      ),
                      3.6.ph,
                      SizedBox(
                        width: 80.w,
                        height: 20.h,
                        child: const ShimmerWidget(),
                      ),
                    ],
                  ),
                ),
              ),
              10.ph,
            ],
          ),
        ),
      ],
    );
  }
}
