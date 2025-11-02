import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/view/improvement/widget/reversed_texts.dart';
import 'package:eazifly/presentation/view/improvement/widget/show_details_container.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_stats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PeerSupport extends StatelessWidget {
  const PeerSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 1000.h,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: StudentStats(horizontalPadding: 0.w),
              ),
            ],
          ),
          8.ph,
          const ShowDetailsPartWidget(),
          8.ph,
          const ReversedTexts(),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) => 8.ph,
              // shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => LectureTimeTableContainer(
                model: HomePageCubit.get(
                  context,
                ).getMySessionsEntities!.data?[index],
              ),
              itemCount:
                  HomePageCubit.get(
                    context,
                  ).getMySessionsEntities?.data?.length ??
                  0,
            ),
          ),
        ],
      ),
    );
  }
}
