import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/chat/messages_screen/message_item.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DmView extends StatelessWidget {
  const DmView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onTitleTapped: () {},
        isDmView: true,
        isCenterTitle: true,
        mainTitle: "ياسر  محمود",
        leadingText: "الرسائل",
        leadingIcon: Icons.arrow_back_ios,
        customAction: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: IconsContainer(
                width: 48.w,
                containerColor: MainColors.white,
                iconWidget: SvgPicture.asset(
                  MyImages.verticalDots,
                  fit: BoxFit.scaleDown,
                )),
          )
        ],
      ),
      body: ListView(
        children: [
          const Divider(
            thickness: 1,
            color: MainColors.lightGray,
          ),
          40.ph,
          const TextMessageItem(
            isSentText: true,
          ),
          24.ph,
          const TextMessageItem(
            isSentText: false,
          ),
          10.ph,
        ],
      ),
    );
  }
}
