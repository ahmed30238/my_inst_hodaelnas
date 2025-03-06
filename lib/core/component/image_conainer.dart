import 'package:eazifly/core/images/my_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class ImageContainer extends StatelessWidget {
  final double? containerWidth;
  final double? containerHeight;
  final String? image;
  final double? radius;
  const ImageContainer({
    super.key,
    this.containerHeight,
    this.containerWidth,
    this.image,
    this.radius
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width:containerWidth?? 48.w,
      height:containerHeight?? 32.h,
      decoration: BoxDecoration(
        image:  DecorationImage(
          fit: BoxFit.cover,
          image:  AssetImage(
           image?? MyImages.persona,
          ),
        ),
        borderRadius: BorderRadius.circular(
         radius?? 8.r,
        ),
      ),
    );
  }
}