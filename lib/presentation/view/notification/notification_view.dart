import 'package:eazifly/core/component/account_data_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/notification/notification_cubit.dart';
import 'package:eazifly/presentation/controller/notification/notification_state.dart';
import 'package:eazifly/presentation/view/notification/widgets/bottom_sheet_message_type.dart';
import 'package:eazifly/presentation/view/notification/widgets/notification_list_tile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

List<String> messageTypeList = ["SMS", "Whatsapp"];

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!; // إضافة متغير lang
    return Scaffold(
      appBar: AccountDataAppbar(
        onTap: () => Navigator.pop(context),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          24.ph,
          BlocBuilder<NotificationCubit, NotificationState>(
            builder: (context, state) {
              var cubit = NotificationCubit.get(context);
              return Column(children: [
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => BlocProvider.value(
                        value: cubit,
                        child: NotificationBottomSheet(
                          onSmsTap: cubit.changeSmsState,
                          onwhatsappTap: cubit.changeWhatsAppState,
                        ),
                      ),
                    );
                  },
                  child: CustomNotificationListTile(
                    onChanged: cubit.changeSwitchState,
                    isTurned: cubit.turnedOn,
                    iconWidget: Row(
                      children: [
                        CupertinoSwitch(
                          value: cubit.turnedOn,
                          onChanged: cubit.changeSwitchState,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.r,
                        ),
                      ],
                    ),
                    icon: MyImages.settingNotification,
                    title: lang.notifications, // استخدام المتغير lang
                    subTitle: lang.data, // استخدام المتغير lang
                  ),
                ),
              ]);
            },
          ),
        ],
      ),
    );
  }
}

class NotificationBottomSheet extends StatelessWidget {
  final Function(bool)? onSmsTap;
  final Function(bool)? onwhatsappTap;
  const NotificationBottomSheet({
    super.key,
    required this.onSmsTap,
    required this.onwhatsappTap,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!; // إضافة متغير lang
    var cubit = NotificationCubit.get(context);
    return CustomBottomSheetDesign(
        widget: BlocBuilder(
          builder: (context, state) => ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              24.ph,
              Align(
                  alignment: Alignment.center,
                  child: Text(
                    lang.messagingType, // استخدام المتغير lang
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 14,
                    ),
                  )),
              20.ph,
              Text(
                lang.chooseSuitableMethod, // استخدام المتغير lang
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                ),
              ),
              16.ph,
              ...List.generate(
                messageTypeList.length,
                    (index) => Padding(
                  padding: EdgeInsets.only(bottom: 8.w),
                  child: BottomSheetMessageTypeRow(
                    messageData: lang.data, // استخدام المتغير lang
                    messageType: messageTypeList[index],
                    onChange: index == 0 ? onSmsTap : onwhatsappTap,
                    switchValue: index == 0 ? cubit.isSms : cubit.isWhatsApp,
                  ),
                ),
              ),
            ],
          ),
          bloc: cubit,
        ));
  }
}

class CustomBottomSheetDesign extends StatelessWidget {
  final double? radius;
  final double? height;
  final double? width;
  final Widget? widget;

  const CustomBottomSheetDesign({
    super.key,
    this.height,
    this.radius,
    this.widget,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? 277.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(radius ?? 16.r),
          topLeft: Radius.circular(radius ?? 16.r),
        ),
        color: Colors.white,
      ),
      child: widget,
    );
  }
}