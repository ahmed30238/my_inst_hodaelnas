import 'dart:developer';

import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:eazifly/core/enums/student_success_status.dart';
import 'package:eazifly/core/enums/task_deliver_status.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/main_page/widgets/time_table_model.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flash/flash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

TimeTableModel changeLectureTypeCases(String state) {
  switch (state) {
    case "pending":
      return TimeTableModel(
        buttonText: "12 ساعة : 30 دقيقة",
        lineColor: MainColors.blueTextColor,
        containerColor: MainColors.lightblue,
        buttonColor: MainColors.blueTextColor,
      );
    case "finished":
      return TimeTableModel(
        buttonText: "انتهت",
        lineColor: MainColors.red,
        containerColor: MainColors.lightRed,
        buttonColor: MainColors.red,
      );
    case "started":
      return TimeTableModel(
          buttonText: "إعادة دخول",
          lineColor: MainColors.greenTeal,
          containerColor: MainColors.lightgreenTeal,
          buttonColor: MainColors.greenTeal);
    case "ended":
      return TimeTableModel(
        buttonText: "تقرير المحاضرة",
        lineColor: MainColors.grayTextColors,
        containerColor: MainColors.veryLightGrayFormField,
        buttonColor: MainColors.grayTextColors,
      );
    case "canceled":
      return TimeTableModel(
        buttonText: "تم الغاءها",
        lineColor: MainColors.yellow,
        containerColor: MainColors.lightYellow,
        buttonColor: MainColors.yellow,
      );

    default:
      return TimeTableModel(
        buttonText: "تقرير المحاضرة",
        lineColor: MainColors.blueTextColor,
        containerColor: MainColors.lightblue,
        buttonColor: MainColors.blueTextColor,
      );
  }
}

String? customValidation(String? value) {
  if (value!.isEmpty) {
    return 'required';
  }
  return null;
}

delightfulToast({
  required String message,
  required BuildContext context,
  Color? toastColor,
}) {
  DelightToastBar(
    autoDismiss: true,
    position: DelightSnackbarPosition.top,
    // snackbarDuration: Duration(microseconds: 400),
    builder: (context) => ToastCard(
      color: toastColor,
      leading: const Icon(
        Icons.flutter_dash,
        size: 28,
      ),
      title: Text(
        message,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    ),
  ).show(context);
}

String formatDate(DateTime value) {
  String formattedDate = "";

  try {
    DateFormat format = DateFormat("yyyy-MM-dd");
    DateTime date = format.parse(value.toIso8601String());
    formattedDate = date.toString();
  } on FormatException catch (e) {
    log('Invalid date format: $e');
  }
  return formattedDate;
}

String formatDateTime(DateTime dateTime) {
  final dateFormat =
      DateFormat('yyyy/MM/dd hh:mm a'); // مثال: 2025/05/25 03:45 PM
  return dateFormat.format(dateTime);
}

Future<dynamic> showModalSheet(
  BuildContext context, {
  final bool? isDismissed,
  final bool? safeArea,
  final bool? isFixedSize,
  final double? minHeight,
  final double? maxHeight,
  required Widget widget,
}) {
  return showModalBottomSheet(
    isScrollControlled: isFixedSize ?? true,
    // clipBehavior: Clip.antiAliasWithSaveLayer,
    constraints: BoxConstraints(
      minHeight: minHeight ?? 700.h,
      maxHeight: maxHeight ?? 800.h,
    ),

    isDismissible: isDismissed ?? true,
    useSafeArea: safeArea ?? true,
    // shape: ShapeBorderClipper(shape: shape),
    context: context,
    useRootNavigator: true,
    builder: (context) => widget,
  );
}

Future<XFile?> pickImageFromGallery() async {
  final ImagePicker picker = ImagePicker();
  final XFile? image = await picker.pickImage(source: ImageSource.gallery);

  return image;
}

void back(context) => Navigator.pop(context);

Future<List<XFile>?> pickMultiImageFromGallery() async {
  final ImagePicker picker = ImagePicker();
  final List<XFile> images = await picker.pickMultiImage();

  return images;
}

void showFlashBar({required BuildContext context, required String message}) {
  showFlash(
    context: context,
    duration: const Duration(seconds: 2),
    builder: (_, controller) {
      return Flash(
        controller: controller,

        position: FlashPosition.bottom,
        // margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        // borderRadius: BorderRadius.circular(10),
        child: FlashBar(
          controller: controller,
          content: Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
          ),
          showProgressIndicator: false,
          progressIndicatorBackgroundColor: Colors.transparent,
          progressIndicatorValueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.primary),
        ),
      );
    },
  );
}

BtnColors studentStatus(StudentStatus state) {
  switch (state) {
    case StudentStatus.successful:
      return BtnColors(
          containerColor: MainColors.lightgreenTeal,
          textColor: MainColors.greenTeal,
          text: "ناجح");
    case StudentStatus.acceptable:
      return BtnColors(
          textColor: MainColors.blueTextColor,
          containerColor: MainColors.lightblue,
          text: "مقبول");
    case StudentStatus.failed:
      return BtnColors(
          textColor: MainColors.red,
          containerColor: MainColors.lightRed,
          text: "راسب");

    default:
      return BtnColors(
          textColor: MainColors.yellow,
          containerColor: MainColors.lightYellow,
          text: "جديد");
  }
}

List<DateTime> getNext7Days() {
  final today = DateTime.now();
  return List.generate(7, (index) => today.add(Duration(days: index)));
}

List<String> getNext7DayNames() {
  final today = DateTime.now();
  return List.generate(7, (index) {
    final day = today.add(Duration(days: index));
    return DateFormat('EEEE').format(day);
  });
}

List<String> generateTimeSlots24Hour() {
  List<String> slots = [];
  for (int hour = 0; hour < 24; hour++) {
    for (int minute = 0; minute < 60; minute += 15) {
      slots.add(
          '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}');
    }
  }
  return slots;
}

DeliverStatusModel deliveryState(DeliverStatus state) {
  switch (state) {
    case DeliverStatus.deliverDone:
      return DeliverStatusModel(
        text: "تم التسليم",
        color: MainColors.lightgreenTeal,
        textColor: MainColors.greenTeal,
      );
    case DeliverStatus.notDelivered:
      return DeliverStatusModel(
        text: "لم يتم التسليم",
        color: MainColors.lightRed,
        textColor: MainColors.red,
      );
    case DeliverStatus.deliverUnderReview:
      return DeliverStatusModel(
        text: "قيد المراجعة",
        color: MainColors.lightblue,
        textColor: MainColors.blueTextColor,
      );

    default:
      return DeliverStatusModel(
        text: "error",
        color: Colors.red,
        textColor: Colors.white,
      );
  }
}

Future<void> openUrl(String url) async {
  final Uri uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw 'لا يمكن فتح الرابط: $url';
  }
}
