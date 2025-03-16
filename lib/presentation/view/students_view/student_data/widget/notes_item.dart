import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class NotesItem extends StatefulWidget {
  final int? id;
  final bool? isRead;
  final VoidCallback onTap;
  const NotesItem({
    super.key,
    this.isRead = false,
    required this.onTap,
    this.id,
  });

  @override
  State<NotesItem> createState() => _NotesItemState();
}

class _NotesItemState extends State<NotesItem>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    // StudentsCubit.get(context).initslidablecontroller(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Slidable(
      // controller: StudentsCubit.get(context).slidablecontroller,
      key: ValueKey(widget.id ?? 0),
      closeOnScroll: true,
      direction: Axis.horizontal,
      useTextDirection: false,
      startActionPane: ActionPane(
        extentRatio: .20,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            autoClose: true,
            onPressed: (context) {},
            backgroundColor: MainColors.white,
            foregroundColor: MainColors.blueTextColor,
            label: 'مقروءة',
          ),
        ],
      ),
      child: InkWell(
        onTap: widget.onTap,
        child: Container(
          height: 80.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          color: widget.isRead! ? MainColors.lightRed : Colors.white,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ImageContainer(
                        shape: BoxShape.circle,
                        image: MyImages.persona,
                        containerHeight: 20.h,
                        containerWidth: 20.w,
                      ),
                      4.pw,
                      Text(
                        "أ/ايمن المحمدي",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: MainColors.grayTextColors,
                        ),
                      )
                    ],
                  ),
                  Text(
                    "12-2-2025",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
                    ),
                  ),
                ],
              ),
              8.ph,
              Text(
                "الطالب بحاجة الي تحسين في حل المسائل الطبيقية في الفيزياء يفضل تقديم تماين اضافية",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
