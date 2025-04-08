import 'dart:convert';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

class ScheduleDayItem extends StatefulWidget {
  final String dayText;
  final bool? noDates;
  final int dayIndex;
  const ScheduleDayItem({
    super.key,
    required this.dayText,
    this.noDates = false,
    required this.dayIndex,
  });

  @override
  State<ScheduleDayItem> createState() => _ScheduleDayItemState();
}

class _ScheduleDayItemState extends State<ScheduleDayItem> {
  late LoginDataModel loginData;
  @override
  void initState() {
    loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: widget.noDates! ? 0 : 10.h),
          child: SizedBox(
            width: 50.w,
            child: Text(
              widget.dayText,
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: MainColors.blackText,
              ),
            ),
          ),
        ),
        8.pw,
        widget.noDates!
            ? Text(
                "لا يوجد مواعيد",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: MainColors.blueTextColor,
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  WorkingScheduleCubit.get(context)
                      .dayAppointmentList[widget.dayIndex]
                      .length,
                  (index) => WorkingScheduleCubit.get(context)
                      .dayAppointmentList[widget.dayIndex][index],
                ),
              ),
      ],
    );
  }
}
