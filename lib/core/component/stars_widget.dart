import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StarsWidget extends StatelessWidget {
  final double rating;
  final double starSize;
  final void Function(double) onRatingUpdate;

  const StarsWidget({
    super.key,
    required this.rating,
    required this.starSize,
    required this.onRatingUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      textDirection: TextDirection.rtl,
      updateOnDrag: true,
      wrapAlignment: WrapAlignment.end,
      // ignoreGestures: true,
      initialRating: rating,
      minRating: 1,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      itemSize: starSize,
      // itemPadding: EdgeInsets.symmetric(horizontal: 2.0.h),
      itemBuilder: (context, _) => Icon(
        Icons.star,
        color: MainColors.starColor,
        size: 13.r,
      ),
      onRatingUpdate: onRatingUpdate, // set onRatingUpdate to null to make the widget read-only
    );
  }
}
