import 'dart:developer';

import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> onStartSlotTapped({
  required BuildContext context,
  required WorkingScheduleCubit cubit,
  required int index,
  required int dayIndex,
}) async {
  final RenderBox renderBox = context.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);

  final String? selected = await showMenu<String>(
    context: context,
    constraints: BoxConstraints(maxHeight: 250.h),
    color: Colors.white,
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: Colors.grey.shade300),
    ),
    position: RelativeRect.fromLTRB(
      offset.dx + 190.w,
      offset.dy + 40.h,
      offset.dx + renderBox.size.width,
      offset.dy,
    ),
    items: List.generate(
      generateTimeSlots24Hour().length,
      (i) => PopupMenuItem<String>(
        value: generateTimeSlots24Hour()[i],
        child: Text(generateTimeSlots24Hour()[i]).center(),
      ),
    ),
  );

  if (selected != null) {
    log("Selected Start Time: $selected");
    cubit.updateStartTime(dayIndex, index, selected);
  }
}

Future<void> onEndSlotTapped({
  required BuildContext context,
  required WorkingScheduleCubit cubit,
  required int index,
  required int dayIndex,
}) async {
  final RenderBox renderBox = context.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);

  final String? selected = await showMenu<String>(
    context: context,
    constraints: BoxConstraints(maxHeight: 250.h),
    color: Colors.white,
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: Colors.grey.shade300),
    ),
    position: RelativeRect.fromLTRB(
      offset.dx + 100.w,
      offset.dy + 40.h,
      offset.dx + renderBox.size.width,
      offset.dy,
    ),
    items: List.generate(
      generateTimeSlots24Hour().length,
      (i) => PopupMenuItem<String>(
        value: generateTimeSlots24Hour()[i],
        child: Text(generateTimeSlots24Hour()[i]),
      ),
    ),
  );

  if (selected != null) {
    log("Selected End Time: $selected");
    cubit.updateEndTime(dayIndex, index, selected);
  }
}
