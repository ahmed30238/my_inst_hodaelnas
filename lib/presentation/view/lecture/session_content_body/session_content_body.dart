import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors/main_colors.dart';
import '../../../../core/theme/text_styles.dart/styles.dart';

class SessionContentItem {
  final String name;
  final String duration;
  final String createdAt;
  final SessionContentType type;
  final bool isSelected;

  SessionContentItem({
    required this.name,
    required this.duration,
    required this.createdAt,
    required this.type,
    this.isSelected = false,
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
        return Colors.red;
      case SessionContentType.optional:
        return Colors.orange;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case SessionContentType.required:
        return Colors.red.withValues(alpha: 0.1);
      case SessionContentType.optional:
        return Colors.orange.withValues(alpha: 0.1);
    }
  }
}

class SessionContentBody extends StatelessWidget {
  final List<SessionContentItem> items;
  final void Function(int index, bool? val)? onChanged;

  const SessionContentBody({super.key, required this.items, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return EnhancedContentCheckRowWidget(
          item: items[index],
          onChanged: (val) => onChanged?.call(index, val),
          index: index,
        );
      },
      separatorBuilder: (context, index) => 12.ph,
      itemCount: items.length,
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
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => onChanged?.call(!item.isSelected),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOutCubic,
          margin: EdgeInsets.symmetric(vertical: 2.h),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: item.isSelected
                ? MainColors.primary.withValues(alpha: 0.08)
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: item.isSelected
                  ? MainColors.primary.withValues(alpha: 0.3)
                  : const Color(0xFFE8E8E8),
              width: item.isSelected ? 2 : 1,
            ),
            boxShadow: [
              if (item.isSelected) ...[
                BoxShadow(
                  color: MainColors.primary.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                  spreadRadius: -4,
                ),
              ],
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              // الصف الأول - الاسم والتوجل
              Row(
                children: [
                  // Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title with enhanced typography
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 17,
                            color: item.isSelected
                                ? MainColors.primary
                                : const Color(0xFF212121),
                          ),
                          child: Text(item.name),
                        ),

                        4.ph,

                        // Status text
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: 0.8,
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: MainTextStyle.mediumTextStyle(
                              fontSize: 13,
                              color: item.isSelected
                                  ? MainColors.primary.withValues(alpha: 0.8)
                                  : const Color(0xFF757575),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  item.isSelected
                                      ? Icons.check_circle_outline
                                      : Icons.radio_button_unchecked,
                                  size: 14,
                                  color: item.isSelected
                                      ? MainColors.primary.withValues(
                                          alpha: 0.8,
                                        )
                                      : const Color(0xFFBDBDBD),
                                ),
                                4.pw,
                                Text(item.isSelected ? 'Active' : 'Inactive'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Modern Toggle Switch Style
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 50,
                    height: 28,
                    decoration: BoxDecoration(
                      color: item.isSelected
                          ? MainColors.primary
                          : const Color(0xFFE0E0E0),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: item.isSelected
                              ? MainColors.primary.withValues(alpha: 0.3)
                              : const Color(0xFFBDBDBD).withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      alignment: item.isSelected
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        width: 24,
                        height: 24,
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              12.ph,

              // الصف الثاني - المعلومات الإضافية
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: item.isSelected
                      ? MainColors.primary.withValues(alpha: 0.05)
                      : const Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: item.isSelected
                        ? MainColors.primary.withValues(alpha: 0.15)
                        : const Color(0xFFF0F0F0),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    // Duration
                    Expanded(
                      child: _buildInfoItem(
                        icon: Icons.access_time,
                        label: 'Duration',
                        value: item.duration,
                        isSelected: item.isSelected,
                      ),
                    ),

                    // Divider
                    Container(
                      width: 1,
                      height: 30,
                      color: const Color(0xFFE0E0E0),
                      margin: EdgeInsets.symmetric(horizontal: 12.w),
                    ),

                    // Created At
                    Expanded(
                      child: _buildInfoItem(
                        icon: Icons.calendar_today,
                        label: 'Created',
                        value: item.createdAt,
                        isSelected: item.isSelected,
                      ),
                    ),

                    // Divider
                    Container(
                      width: 1,
                      height: 30,
                      color: const Color(0xFFE0E0E0),
                      margin: EdgeInsets.symmetric(horizontal: 12.w),
                    ),

                    // Type Badge
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: item.type.backgroundColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: item.type.color.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.type == SessionContentType.required
                                ? Icons.priority_high
                                : Icons.info_outline,
                            size: 12,
                            color: item.type.color,
                          ),
                          4.pw,
                          Text(
                            item.type.displayName,
                            style: MainTextStyle.mediumTextStyle(
                              fontSize: 11,
                              color: item.type.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
    required bool isSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 16,
          color: isSelected
              ? MainColors.primary.withValues(alpha: 0.8)
              : const Color(0xFF757575),
        ),
        2.ph,
        Text(
          label,
          style: MainTextStyle.mediumTextStyle(
            fontSize: 10,
            color: isSelected
                ? MainColors.primary.withValues(alpha: 0.7)
                : const Color(0xFF999999),
          ),
        ),
        1.ph,
        Text(
          value,
          style: MainTextStyle.boldTextStyle(
            fontSize: 12,
            color: isSelected ? MainColors.primary : const Color(0xFF333333),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class SafeColors {
  static Color get grey150 => const Color(0xFFE8E8E8);

  static Color get grey100 => const Color(0xFFF5F5F5);

  static Color get grey400 => const Color(0xFFBDBDBD);

  static Color get grey500 => const Color(0xFF757575);

  static Color get grey600 => const Color(0xFF757575);

  static Color get grey900 => const Color(0xFF212121);
}
