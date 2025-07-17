import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/main_page/widgets/nested_avatar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NestedAvatarContainer extends StatelessWidget {
  final String number;
  final double? areaWidth;
  final double? avatarWidth;
  final double? areaHeigt;
  final double? avatarHeigt;
  final double? avatar1Padding;
  final double? avatar2Padding;
  final double? textPadding;
  final Color? textColors;
  final MainAxisAlignment? alignment;
  final List<String> image;
  const NestedAvatarContainer({
    this.areaHeigt,
    this.areaWidth,
    this.avatarHeigt,
    this.avatarWidth,
    this.textColors,
    this.avatar1Padding,
    this.avatar2Padding,
    this.textPadding,
    this.alignment,
    required this.number,
    super.key, required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: alignment ?? MainAxisAlignment.start,
      children: [
        SizedBox(
          width: areaWidth ?? 50.w,
          height: areaHeigt ?? 24.h,
          child: Stack(
            children: List.generate(
              image.length,
              (index) => PositionedItem(
                width: avatarWidth ?? 32.w,
                height: avatarHeigt ?? 32.w,
                padding: index * 15.w,
                image: image[index],
              ),
            ),
          ),
        ),
        textPadding != null
            ? SizedBox(
                width: textPadding,
              )
            : 3.pw,
        Text(
          "$number+",
          style: MainTextStyle.boldTextStyle(
            fontSize: 16,
            color: textColors ?? MainColors.blueTextColor,
          ),
        ),
      ],
    );
  }
}

class NestedAvatarContainerShimmer extends StatelessWidget {
  const NestedAvatarContainerShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 50.w,
          height: 24.h,
          child: Stack(
            children: List.generate(
              3,
              (index) => Positioned(
                right: index * 15.w,
                child: Container(
                  padding: EdgeInsets.zero,
                  width: 24.w,
                  height: 24.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 1.w,
                      color: Colors.white,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: const ShimmerWidget(),
                ),
              ),
            ),
          ),
        ),
        3.pw,
        SizedBox(
          width: 15.w,
          height: 21.h,
          child: const ShimmerWidget(),
        ),
      ],
    );
  }
}
