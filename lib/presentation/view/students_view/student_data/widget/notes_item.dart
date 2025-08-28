import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class NotesItem extends StatelessWidget {
  final int? id;
  final bool? isRead;
  final VoidCallback onTap;
  final String date;
  final String instructor;
  final String feedback;
  // final GetUserFeedbackEntities model;
  // final int index;
  const NotesItem({
    super.key,
    this.isRead = false,
    required this.onTap,
    required this.date,
    required this.instructor,
    required this.feedback,
    this.id,
    // required this.index,
    // required this.model,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!; // إضافة متغير lang
    var cubit = StudentsCubit.get(context);

    return Slidable(
      key: ValueKey(id ?? 0),
      closeOnScroll: true,
      direction: Axis.horizontal,
      useTextDirection: false,
      startActionPane: ActionPane(
        extentRatio: .30,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            autoClose: true,
            onPressed: (context) {
              cubit.openSlidable();
            },
            backgroundColor: MainColors.background,
            foregroundColor: MainColors.primary,
            label: lang.read, // استخدام المتغير lang
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 80.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          color: !isRead! ? MainColors.error : Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      AvatarImage(
                        shape: BoxShape.circle,
                        imageUrl: loginData?.image,
                        height: 20.h,
                        width: 20.w,
                      ),
                      4.pw,
                      Text(
                        instructor,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: MainColors.onSurfaceSecondary,
                        ),
                      )
                    ],
                  ),
                  Text(
                    date,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSurfaceSecondary,
                    ),
                  ),
                ],
              ),
              8.ph,
              Text(
                feedback,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}