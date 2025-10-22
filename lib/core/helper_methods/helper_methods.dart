import 'dart:developer';

import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/enums/student_success_status.dart';
import 'package:eazifly/core/enums/task_deliver_status.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/view/main_page/widgets/time_table_model.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

TimeTableModel changeLectureTypeCases(String state, String label) {
  switch (state) {
    case "pending":
      return TimeTableModel(
        buttonText: label,
        lineColor: MainColors.primary,
        containerColor: MainColors.surface,
        buttonColor: MainColors.primary,
      );
    case "finished":
      return TimeTableModel(
        buttonText: label,
        lineColor: MainColors.error,
        containerColor: MainColors.onError,
        buttonColor: MainColors.error,
      );
    case "started":
      return TimeTableModel(
        buttonText: label,
        lineColor: MainColors.success,
        containerColor: MainColors.onSuccess,
        buttonColor: MainColors.success,
      );
    case "ended":
      return TimeTableModel(
        buttonText: label,
        lineColor: MainColors.onSurfaceSecondary,
        containerColor: MainColors.inputFill,
        buttonColor: MainColors.onSurfaceSecondary,
      );
    case "canceled":
      return TimeTableModel(
        buttonText: label,
        lineColor: MainColors.tertiary,
        containerColor: MainColors.onTertiary,
        buttonColor: MainColors.tertiary,
      );
    case "missed":
      return TimeTableModel(
        buttonText: label,
        lineColor: MainColors.error,
        containerColor: MainColors.onError,
        buttonColor: MainColors.error.withValues(alpha: .5),
      );

    default:
      return TimeTableModel(
        buttonText: "تقرير المحاضرة",
        lineColor: MainColors.primary,
        containerColor: MainColors.surface,
        buttonColor: MainColors.primary,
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
      leading: Image.asset(MyImages.appLogo),
      title: Text(message, style: MainTextStyle.boldTextStyle(fontSize: 14)),
    ),
  ).show(context);
}

String formatDateToYearMonthDay(DateTime value) {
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

String formatDateTimeToYearMonthDayPlusHours(DateTime dateTime) {
  final dateFormat = DateFormat('yyyy/MM/dd hh:mm a');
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
    constraints: BoxConstraints(
      minHeight: minHeight ?? 700.h,
      maxHeight: maxHeight ?? 800.h,
    ),

    isDismissible: isDismissed ?? true,
    useSafeArea: safeArea ?? true,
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

BtnColors studentStatus(StudentStatus state) {
  switch (state) {
    case StudentStatus.successful:
      return BtnColors(
        containerColor: MainColors.onSuccess,
        textColor: MainColors.success,
        text: StudentStatus.successful.title,
      );
    case StudentStatus.acceptable:
      return BtnColors(
        textColor: MainColors.primary,
        containerColor: MainColors.surface,
        text: StudentStatus.acceptable.title,
      );
    case StudentStatus.failed:
      return BtnColors(
        textColor: MainColors.error,
        containerColor: MainColors.onError,
        text: StudentStatus.failed.title,
      );

    default:
      return BtnColors(
        textColor: MainColors.tertiary,
        containerColor: MainColors.onTertiary,
        text: "جديد",
      );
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
        '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}',
      );
    }
  }
  return slots;
}

DeliverStatusModel deliveryState(String state) {
  switch (state) {
    case "pending":
      return DeliverStatusModel(
        text: DeliverStatus.pending.title,
        color: MainColors.onSuccess,
        textColor: MainColors.success,
      );
    case "corrected":
      return DeliverStatusModel(
        text: DeliverStatus.notDelivered.title,
        color: MainColors.onError,
        textColor: MainColors.error,
      );
    case "not_delivered":
      return DeliverStatusModel(
        text: DeliverStatus.pending.title,
        color: MainColors.surface,
        textColor: MainColors.primary,
      );
    default:
      return DeliverStatusModel(
        text: DeliverStatus.pending.title,
        color: MainColors.surface,
        textColor: MainColors.primary,
      );
  }
}

Future<void> openUrl(String url, BuildContext context) async {
  final Uri uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      log('Failed to launch URL $url: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open the link. Please try again.')),
      );
      throw Exception('Failed to launch URL: $e');
    }
  } else {
    log('Could not launch $url as no application can handle it.');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('No application found to open this link.')),
    );
    throw Exception('No application found to open URL: $url');
  }
}

Future<void> handleJoinSession({
  required BuildContext context,
  required int sessionId,
  required DateTime? sessionStartTime,
  required int duration,
  required String lectureState,
}) async {
  final cubit = context.read<HomePageCubit>();
  if (sessionStartTime == null) {
    delightfulToast(message: "وقت الجلسة غير متوفر", context: context);
    return;
  }
  final sessionEndTime = sessionStartTime.add(Duration(minutes: duration));
  final now = DateTime.now();

  log("Session start: $sessionStartTime");
  log("Session end: $sessionEndTime");
  log("Current time: $now");
  log("Duration: $duration minutes");

  bool canJoinSession =
      now.isAfter(sessionStartTime.subtract(Duration(minutes: 3))) &&
      now.isBefore(sessionEndTime);

  if (canJoinSession) {
    await cubit.getMeetingUrl(sessionId: sessionId, context: context);
    final String meetingUrl = cubit.getMeetingUrlEntity?.data ?? "";
    log("Url: $meetingUrl");
    if (meetingUrl.isNotEmpty) {
      if (lectureState != LectureStatesEnum.started.requestValue) {
        await cubit.changeSessionStatusToStarted(sessionId: sessionId);
        if (!context.mounted) return;
        openUrl(meetingUrl, context);
      } else {
        if (!context.mounted) return;
        openUrl(meetingUrl, context);
      }
    } else {
      if (!context.mounted) return;
      delightfulToast(message: "رابط الاجتماع غير متوفر", context: context);
    }
  } else if (now.isBefore(sessionStartTime)) {
    if (!context.mounted) return;
    delightfulToast(message: "الجلسة لم تبدأ بعد", context: context);
  } else {
    if (!context.mounted) return;
    delightfulToast(message: "الجلسة انتهت", context: context);
  }
}
