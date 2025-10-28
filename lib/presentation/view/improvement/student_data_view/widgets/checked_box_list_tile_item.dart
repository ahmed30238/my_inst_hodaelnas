import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/improvement/widget/adaptive_checkbox.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckedBoxListTileItem extends StatelessWidget {
  final String? text;
  final Widget? subTitle;
  final Widget? hPadding;
  final double? imageWidth;
  final double? vPadding;
  final double? areaHeight;
  final double? radius;
  final double? imageheight;
  final double? subTitleFontSize;
  final double? mainTitleFontSize;
  final VoidCallback? onTap;
  final bool isNoImage;

  final dynamic Function(bool? value)? onChanged;
  final String name;
  final String? age;
  final String? image;
  final bool value;
  final OutlinedBorder? checkBoxShape;
  final Color? checkBoxColor;
  final double? checkBoxWidth;

  const CheckedBoxListTileItem({
    super.key,
    required this.onChanged,
    this.areaHeight,
    this.vPadding,
    this.imageWidth,
    this.hPadding,
    this.text,
    required this.name,
    this.age,
    this.image,
    this.radius,
    this.subTitle,
    this.imageheight,
    required this.value,
    this.mainTitleFontSize,
    this.subTitleFontSize,
    this.onTap,
    this.isNoImage = false,
    this.checkBoxShape,
    this.checkBoxColor,
    this.checkBoxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: areaHeight ?? 72.h,
      child: Row(
        children: [
          AdaptiveCheckBox(
            value: value,
            onChanged: onChanged,
            shape: checkBoxShape,
            width: checkBoxWidth,
            color: checkBoxColor,
          ),
          hPadding ?? 2.pw,
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              child: PersonaListTile(
                isNoImage: isNoImage,
                imageContainerWidth: imageWidth ?? 59.w,
                titleFontSize: mainTitleFontSize ?? 14,
                subTitle: subTitle ?? 0.ph,
                verticalPadding: vPadding,
                radius: radius,
                title: name,
                image: image,
                subTitleText: age,
                subTitleFontSize: subTitleFontSize,
                imageContainerHeight: imageheight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
