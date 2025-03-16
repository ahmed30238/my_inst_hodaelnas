import 'package:eazifly/core/enums/task_deliver_status.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/students_view/student_data/deliveries_body_widget_trailing.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';

class DeliveriesBodyWidget extends StatelessWidget {
  const DeliveriesBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => CustomListTile(
        title: "trailing",
        subTitle: "sub title",
        iconContainerColor: MainColors.white,
        trailing: DeliveriesBodyWidgetTrailing(
          state: index == 0
              ? DeliverStatus.deliverDone
              : index == 1
                  ? DeliverStatus.deliverUnderReview
                  : DeliverStatus.notDelivered,
          isDelivered: index == 0 ? true : false,
        ),
        icon: MyImages.drawerSett,
      ),
      separatorBuilder: (context, index) => SeparatedWidget(
        isThereNotes: index == 0 ? true : false,
      ),
      itemCount: 4,
    );
  }
}











