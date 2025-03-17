import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:voice_message_package/voice_message_package.dart';

class VoiceMessageWidget extends StatelessWidget {
  final Color? backgroundColor;
  const VoiceMessageWidget({
    super.key,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      width: 258.w,
      height: 44.h,
      decoration: BoxDecoration(
          color: backgroundColor ?? MainColors.veryLightGrayFormField,
          borderRadius: BorderRadius.circular(12.r)),
      child: Row(
        children: [
          Text(
            "12 ث",
            style: MainTextStyle.boldTextStyle(
              fontSize: 11,
              color: MainColors.grayTextColors,
            ),
          ),
          4.pw,
          SvgPicture.asset(
            MyImages.playIcon,
          ),
          10.pw,
          SizedBox(
            width: 170.w,
            child: VoiceMessageView(
              circelContainerHeight: 0,
              circelContainerwidth: 0,
              controller: VoiceController(
                noiseCount: 45,
                audioSrc:
                    'https://dl.solahangs.com/Music/1403/02/H/128/Hiphopologist%20-%20Shakkak%20%28128%29.mp3',
                maxDuration: const Duration(seconds: 10),
                isFile: false,
                onComplete: () {
                  /// do something on complete
                },
                onPause: () {
                  /// do something on pause
                },
                onPlaying: () {
                  /// do something on playing
                },
                onError: (err) {
                  /// do somethin on error
                },
              ),
              innerPadding: 0,
              cornerRadius: 0,
              backgroundColor:
                  backgroundColor ?? MainColors.veryLightGrayFormField,
              stopDownloadingIcon: const Icon(
                Icons.add,
                size: 0,
              ),
              activeSliderColor: MainColors.blueTextColor,
              size: 0, // play pause
              notActiveSliderColor: MainColors.transparentColor,
              refreshIcon: const Icon(
                Icons.add,
                size: 0,
              ),
              // circlesTextStyle: TextStyle(fontSize: 0.sp,height: 0,color: MainColors.red),
              // circlesColor: MainColors.red,

              counterTextStyle: MainTextStyle.regularTextStyle(
                fontSize: 0,
                color: MainColors.blueTextColor,
              ),
              pauseIcon: const Icon(
                Icons.import_contacts,
                size: 0,
              ),
              playIcon: const Icon(
                Icons.dangerous,
                size: 0,
              ),
            ).center(),
          ),
        ],
      ),
    );
  }
}
