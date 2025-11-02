import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../domain/entities/get_session_content_using_session_id_entity.dart';

class SessionContentItem {
  final String name;
  final String duration;
  final String createdAt;
  final SessionContentType type;
  final List<bool> isSelected;

  SessionContentItem({
    required this.name,
    required this.duration,
    required this.createdAt,
    required this.type,
    this.isSelected = const [],
  });
}

enum SessionContentType { required, optional }

extension SessionTypeExtension on SessionContentType {
  String get displayName {
    switch (this) {
      case SessionContentType.required:
        return 'إجباري';
      case SessionContentType.optional:
        return 'اختياري';
    }
  }

  Color get color {
    switch (this) {
      case SessionContentType.required:
        return MainColors.error;
      case SessionContentType.optional:
        return MainColors.primary;
    }
  }
}

class SessionContentBody extends StatelessWidget {
  // final List<SessionContentItem> items;
  final GetSessionContentUsingSessionIdEntity?
  getSessionContentUsingSessionIdEntity;
  final String sessionId;
  final ScrollController scrollController;

  // final void Function(int index, bool? val)? onChanged;

  const SessionContentBody({
    super.key,
    // required this.items,
    // this.onChanged,
    this.getSessionContentUsingSessionIdEntity,
    required this.scrollController,
    required this.sessionId,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      controller: scrollController,
      itemBuilder: (context, index) {
        final content = getSessionContentUsingSessionIdEntity?.data?[index];
        return EnhancedContentCheckRowWidget(
          item: SessionContentItem(
            name: content?.title ?? "",
            duration: content?.duration.toString() ?? "",
            createdAt: content?.createdAt.toString() ?? "",
            type: content?.type == "required"
                ? SessionContentType.required
                : SessionContentType.optional,
            isSelected: context.read<LectureCubit>().checkedContent,
          ),
          onChanged: (val) {
            context.read<LectureCubit>().addSessionContentAfterSession(
              sessionId: sessionId,
              index: index,
            );
          },
          index: index,
        );
      },
      separatorBuilder: (context, index) => 12.ph,
      itemCount: getSessionContentUsingSessionIdEntity?.data?.length ?? 0,
    );
  }
}

class EnhancedContentCheckRowWidget extends StatelessWidget {
  final SessionContentItem item;
  final void Function(bool? val)? onChanged;
  final int index;

  const EnhancedContentCheckRowWidget({
    super.key,
    required this.item,
    required this.onChanged,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (!item.isSelected[index]) _showConfirmationDialog(context);
      },
      borderRadius: 10.cr,
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: 10.cr,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Opacity(
                opacity: item.isSelected[index] ? 0.6 : 1.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        decoration: item.isSelected[index]
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    4.ph,
                    Row(
                      children: [
                        Text(
                          "${item.duration} دقيقة",
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 15,
                            color: MainColors.gradient,
                          ),
                        ),
                        Text(
                          ' • ',
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 15,
                            color: MainColors.onPrimary,
                          ),
                        ),
                        Text(
                          item.type.displayName,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 15,
                            color: item.type.color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            10.pw,
            InkWell(
              onTap: () => _showConfirmationDialog(context),
              borderRadius: 18.cr,
              child: Container(
                width: 36.w,
                height: 36.h,
                decoration: BoxDecoration(
                  color: item.isSelected[index]
                      ? MainColors.primary
                      : MainColors.outline,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: item.isSelected[index] ? Colors.white : Colors.black54,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: 16.cr),
          title: Text(
            'تأكيد',
            style: MainTextStyle.boldTextStyle(
              fontSize: 20,
              color: Color(0xFF2D3436),
            ),
            textAlign: TextAlign.center,
          ),
          content: Text(
            "هل أنت متأكد أنك أنهيت هذا الجزء؟ لا يمكن التراجع بعد التأكيد.",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 16,
              color: Color(0xFF555555),
            ),
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            CustomElevatedButton(
              width: 80.w,
              onPressed: () => back(context),
              color: MainColors.error,
              radius: 8.r,
              text: 'الغاء',
            ),
            CustomElevatedButton(
              width: 80.w,
              onPressed: () {
                back(context);
                onChanged?.call(!item.isSelected[index]);
              },
              color: MainColors.primary,
              radius: 8.r,
              text: 'تأكيد',
            ),
          ],
        );
      },
    );
  }
}
