import 'dart:convert';

import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get_storage/get_storage.dart';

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
    var cubit = StudentsCubit.get(context);

    var loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(
          StorageEnum.loginModel.name,
        ),
      ),
    );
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
            backgroundColor: MainColors.white,
            foregroundColor: MainColors.blueTextColor,
            label: 'مقروءة',
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 80.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          color: !isRead! ? MainColors.lightRed : Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ImageContainer(
                        shape: BoxShape.circle,
                        image: loginData.image,
                        containerHeight: 20.h,
                        containerWidth: 20.w,
                      ),
                      4.pw,
                      Text(
                        instructor,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: MainColors.grayTextColors,
                        ),
                      )
                    ],
                  ),
                  Text(
                    date,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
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
