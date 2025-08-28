import 'dart:developer';

import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/show_fullscreen_image_view.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildAttachments(List<String> attachments, {
  required TestsAndDeliveryCubit cubit,
  required String title,
  required BuildContext context,
}) {
  var lang = context.loc!;
  if (attachments.isEmpty || attachments.first.isEmpty) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lang.noAttachments,
          style: MainTextStyle.regularTextStyle(
            fontSize: 12,
            color: MainColors.onSurfaceSecondary,
          ),
        ),
        8.ph,
      ],
    );
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        height: 120.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: attachments.length,
          separatorBuilder: (_, __) => 8.pw,
          itemBuilder: (context, index) {
            final file = attachments[index];
            final isPdf = file.toLowerCase().endsWith('.pdf');
            final isImage = ['.jpg', '.jpeg', '.png', '.gif']
                .any((ext) => file.toLowerCase().endsWith(ext));

            return GestureDetector(
              onTap: () =>
                  handleAttachmentTap(
                    fileUrl: file,
                    cubit: cubit,
                    context: context,
                    fileType: isPdf ? "pdf" : "image",
                    title: title,
                  ),
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(
                    width: 110.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: MainColors.surfaceVariant,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4.r,
                          offset: Offset(0, 2.h),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isPdf) ...[
                          Icon(
                            Icons.picture_as_pdf,
                            size: 40.sp,
                            color: Colors.red,
                          ),
                          4.ph,
                          Text(
                           lang.pdfFile,
                            style: MainTextStyle.regularTextStyle(fontSize: 10),
                          ),
                        ] else
                          if (isImage) ...[
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.r),
                              child: AvatarImage(
                                imageUrl: file,
                                width: 100.w,
                                height: 80.h,
                              ),
                            ),
                          ] else
                            ...[
                              Icon(
                                Icons.insert_drive_file,
                                size: 40.sp,
                                color: Colors.blue,
                              ),
                              4.ph,
                              Text(
                               lang.file,
                                style: MainTextStyle.regularTextStyle(
                                    fontSize: 10),
                              ),
                            ],
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Text(
                            file
                                .split('/')
                                .last,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 10,
                              color: MainColors.onSurfaceSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      8.ph,
    ],
  );
}

void showFullScreenImage(BuildContext context, String imageUrl) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => FullScreenImageView(imageUrl: imageUrl),
    ),
  );
}

void handleAttachmentTap({
  required String fileUrl,
  required TestsAndDeliveryCubit cubit,
  required BuildContext context,
  required String fileType,
  required String title,
}) {
  if (fileUrl.toLowerCase().endsWith('.pdf')) {
    cubit.openFile(
      fileUrl: fileUrl,
      fileType: fileType,
      context: context,
      title: title,
    );
  } else {
    log("image tapped");
    showFullScreenImage(context, fileUrl);
  }
}
