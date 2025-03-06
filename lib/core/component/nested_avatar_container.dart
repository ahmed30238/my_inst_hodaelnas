import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/main_page/widgets/nested_avatar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NestedAvatarContainer extends StatelessWidget {
  final double? areaWidth;
  final double? avatarWidth;
  final double? areaHeigt;
  final double? avatarHeigt;
  final double? avatar1Padding;
  final double? avatar2Padding;
  final double? textPadding;
  final Color? textColors;
  const NestedAvatarContainer({
    this.areaHeigt,
    this.areaWidth,
    this.avatarHeigt,
    this.avatarWidth,
    this.textColors,
    this.avatar1Padding,
    this.avatar2Padding,
    this.textPadding,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: areaWidth ?? 83.w,
      height: areaHeigt ?? 24.h,
      child: Stack(
        children: [
          ...List.generate(
            3,
            (index) => PositionedItem(
              width: avatarWidth ?? 32.w,
              height: avatarHeigt ?? 32.w,
              padding: index == 0
                  ? 0
                  : index == 1
                      ? avatar1Padding ?? 15.w
                      : avatar2Padding ?? 30.w,
            ),
          ),
          Positioned(
            left: textPadding ?? 7.w,
            child: Text(
              "9+",
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
                color: textColors ?? Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
