import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/main_page/widgets/time_table_model.dart';
import 'package:flash/flash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

TimeTableModel changeLectureTypeCases(int index) {
  switch (index) {
    case 0:
      return timeTableChars[index];
    case 1:
      return timeTableChars[index];

    default:
      return TimeTableModel(
        buttonText: "تقرير المحاضرة",
        lineColor: MainColors.blueTextColor,
        containerColor: MainColors.lightblue,
        buttonColor: MainColors.blueTextColor,
      );
  }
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
    context: context,
    builder: (context) => widget,
  );
}

Future<XFile?> pickImageFromGallery() async {
  final ImagePicker picker = ImagePicker();
  final XFile? image = await picker.pickImage(source: ImageSource.gallery);

  return image;
}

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