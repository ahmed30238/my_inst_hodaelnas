import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeclinedRequestsBody extends StatelessWidget {
  const DeclinedRequestsBody({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CancelationRequestsCubit>();
    return Column(
      children: [
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            var declinedRequests = cubit.declindedCancelledSessions;
            if (declinedRequests.isEmpty) {
              return Column(
                children: [
                  100.ph,
                  const NoDataAnimatedImageWidget(message: "لا يوجد طلبات"),
                ],
              );
            }
            return Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  var declinedItem = declinedRequests[index];
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    height: 150.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: MainColors.surface,
                      borderRadius: 12.cr,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "سبب طلب الالغاء",
                              style: MainTextStyle.boldTextStyle(fontSize: 12),
                            ),
                            Text(
                              "${declinedItem.reason}",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 12,
                                color: MainColors.onSurfaceSecondary,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "تاريخ المحاضرة المطلوب الغاءها",
                              style: MainTextStyle.boldTextStyle(fontSize: 12),
                            ),
                            Text(
                              "${declinedItem.session?.sessionDate.toString().substring(0, 10)}",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 12,
                                color: MainColors.onSurfaceSecondary,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "موعد المحاضرة المطلوب الغاءها",
                              style: MainTextStyle.boldTextStyle(fontSize: 12),
                            ),
                            Text(
                              "${declinedItem.session?.sessionTime?.substring(0, 5)} الي ${declinedItem.session?.sessionTimeTo?.substring(0, 5)}",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 12,
                                color: MainColors.onSurfaceSecondary,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "حالة الطلب",
                              style: MainTextStyle.boldTextStyle(fontSize: 12),
                            ),
                            Text(
                              "${declinedItem.status}",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 12,
                                color: MainColors.onSurfaceSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) => 16.ph,
                itemCount: declinedRequests.length,
              ),
            );
          },
        ),
      ],
    );
  }
}
