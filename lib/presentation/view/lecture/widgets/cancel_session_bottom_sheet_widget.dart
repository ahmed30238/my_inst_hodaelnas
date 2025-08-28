import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/cancel_reason_item.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CancelSessionBottomSheetWidget extends StatefulWidget {
  const CancelSessionBottomSheetWidget({
    super.key,
    required this.cubit,
    required this.sessionId,
  });

  final LectureCubit cubit;
  final int sessionId;

  @override
  State<CancelSessionBottomSheetWidget> createState() => _CancelSessionBottomSheetWidgetState();
}

class _CancelSessionBottomSheetWidgetState extends State<CancelSessionBottomSheetWidget> {
  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return CustomBottomSheetDesign(
      radius: 16.r,
      height: 405.h,
      widget: Column(
        children: [
          24.ph,
          Text(
            lang.whatCancelReason,
            style: MainTextStyle.boldTextStyle(
              fontSize: 14,
            ),
          ),
          20.ph,
          Expanded(
            child: BlocBuilder(
              bloc: widget.cubit,
              builder: (context, state) => ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                ),
                itemBuilder: (context, index) {
                  var reason =
                      widget.cubit.getCancelSessionReasonEntities?.data?[index];
                  return CancelReasonItem(
                    isSelected: index == widget.cubit.cancelReasonIndex,
                    onTap: () {
                      widget.cubit.changeCancelReasonIndex(
                        index,
                      );
                    },
                    reason: reason?.title ?? "",
                  );
                },
                separatorBuilder: (context, index) => 16.ph,
                itemCount:
                    widget.cubit.getCancelSessionReasonEntities?.data?.length ?? -1,
              ),
            ),
          ),
          BlocBuilder(
            bloc: widget.cubit,
            builder: (context, state) => CustomElevatedButton(
              text: lang.submitRequest,
              radius: 16.r,
              onPressed: widget.cubit.postCancelSessionLoader
                  ? () {}
                  : () async {
                      await widget.cubit.postCancelSession(widget.sessionId, context).then(
                        (value) {
                          if (mounted) {
                            back(context);
                          }
                        },
                      );
                    },
              color: MainColors.primary,
              width: 343.w,
              height: 48.h,
              child: widget.cubit.postCancelSessionLoader
                  ? const CircularProgressIndicator.adaptive()
                  : null,
            ),
          ),
          32.ph,
        ],
      ),
    );
  }
}
