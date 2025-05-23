import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

onStartSlotTapped({
  required BuildContext context,
  required WorkingScheduleCubit cubit,
  required int index,
  required int dayIndex,
}) {
  final RenderBox renderBox = context.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);

  showMenu(
    constraints: BoxConstraints(
      maxHeight: 250.h,
    ),
    color: Colors.white,
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: Colors.grey.shade300),
    ),
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx + 190.w,
      offset.dy + 40.h,
      offset.dx + renderBox.size.width,
      offset.dy,
    ),
    items: List.generate(
      generateTimeSlots24Hour().length,
      (index) => PopupMenuItem(
        onTap: () {
          cubit.changeStartTimeIndex(index);
          cubit.selectedTime(generateTimeSlots24Hour()[index]);
        },
        value: generateTimeSlots24Hour()[index],
        child: Text(
          generateTimeSlots24Hour()[index],
        ).center(),
      ),
    ),
  ).then(
    (value) {
      cubit.editStartTime(
        context,
        dayIndex,
        index,
      );
    },
  );
}

onEndSlotTapped({
  required BuildContext context,
  required WorkingScheduleCubit cubit,
  required int index,
  required int dayIndex,
}) {
  final RenderBox renderBox = context.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);

  showMenu(
    constraints: BoxConstraints(
      maxHeight: 250.h,
    ),
    color: Colors.white, // الخلفية البيضاء
    elevation: 3, // ظل خفيف
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(color: Colors.grey.shade300), // حدود خفيفة
    ),
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx + 100.w,
      offset.dy + 40.h,
      offset.dx + renderBox.size.width,
      offset.dy,
    ),
    items: List.generate(
      generateTimeSlots24Hour().length,
      (index) => PopupMenuItem(
        onTap: () {
          cubit.changeStartTimeIndex(index);
          cubit.selectedTime(generateTimeSlots24Hour()[index]);
        },
        value: generateTimeSlots24Hour()[index],
        child: Text(
          generateTimeSlots24Hour()[index],
        ),
      ),
    ),
  ).then(
    (value) {
      cubit.editEndTime(
        context,
        dayIndex,
        index,
      );
    },
  );
}
