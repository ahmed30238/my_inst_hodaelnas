import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChosenProgramForExamBody extends StatelessWidget {
  const ChosenProgramForExamBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => CheckedBoxListTileItem(
        age: "",
        name: "",
        image: "",
        imageWidth: 56.w,
        imageheight: 40.h,
        onChanged: (p0) {},
        value: true,
        radius: 4.r,
        areaHeight: 56.h,
        vPadding: 0,
        hPadding: 16.ph,
        mainTitleFontSize: 14,
      ),
      itemCount: 10,
      separatorBuilder: (context, index) => 10.ph,
    );
  }
}
