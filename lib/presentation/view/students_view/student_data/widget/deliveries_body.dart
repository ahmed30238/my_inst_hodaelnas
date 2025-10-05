import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/enums/task_deliver_status.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/student_data/deliveries_body_widget_trailing.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class DeliveriesBodyWidget extends StatelessWidget {
  final int listLength;
  final List<String> title;
  final List<String> subTitle;
  final double? separatorPadding;
  final List<bool> hasNote;
  final Function(int index) onTap;
  final List<String> fullMark;
  final List<String> studentMark;
  final List<String> state;

  const DeliveriesBodyWidget({
    super.key,
    required this.listLength,
    required this.title,
    required this.subTitle,
    required this.hasNote,
    this.separatorPadding,
    required this.onTap,
    required this.fullMark,
    required this.studentMark,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    if (listLength == 0 ||
        title.isEmpty ||
        subTitle.isEmpty ||
        hasNote.isEmpty) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              lang.noDeliveries,
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
              ).copyWith(color: MainColors.onPrimary),
            ),
          ),
        ],
      );
    }

    final safeLength = [
      listLength,
      title.length,
      subTitle.length,
      hasNote.length,
    ].reduce((a, b) => a < b ? a : b);

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: safeLength,
      itemBuilder: (context, index) {
        return Column(
          children: [
            CustomListTile(
              onTap: () {
                onTap.call(index);
              },
              title: title[index],
              subTitle: subTitle[index].length > 16
                  ? subTitle[index].substring(0, 16)
                  : subTitle[index],
              iconContainerColor: MainColors.background,
              trailing: DeliveriesBodyWidgetTrailing(
                state: state[index],
                isDelivered:
                    DeliverStatus.deliverDone.requestValue == state[index],
                fullMark: fullMark[index],
                studentMark: studentMark[index],
              ),
              icon: MyImages.drawerSett,
            ),
            if (index == safeLength - 1) SizedBox(height: 16.h),
          ],
        );
      },
      separatorBuilder: (context, index) {
        return SeparatedWidget(isThereNotes: hasNote[index]);
      },
    );
  }
}
