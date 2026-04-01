import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/general_models/session_item_model.dart';
import 'package:eazifly/presentation/view/main_page/widgets/nested_avatar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureTimeTableContainer extends StatelessWidget {
  final GeneralSessionItemModel? model;
  final VoidCallback? onTap;

  const LectureTimeTableContainer({required this.model, this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ── Values from model (same fields as before) ─────────────────────────────
    final String time = model?.sessionTime?.substring(0, 5) ?? '--:--';
    final String duration = '${model?.duration ?? '--'}';
    final String title = model?.programTitle ?? '';
    final String statusKey = model?.status?.key ?? '';
    final String statusLabel = model?.status?.label ?? '';
    final List users = model?.users ?? [];

    // Reuse the existing color helper — no change to logic
    final typeCase = changeLectureTypeCases(statusKey, statusLabel);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // ── Colored left/right border bar (RTL → right side) ─────────────
            Positioned(
              right: 0,
              top: 18.h,
              bottom: 18.h,
              child: Container(
                width: 4.w,
                decoration: BoxDecoration(
                  // use the existing lineColor from changeLectureTypeCases
                  color: typeCase.lineColor,
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(4.r),
                  ),
                ),
              ),
            ),

            // ── Card content ──────────────────────────────────────────────────
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 18.h, 20.w, 18.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Time column (same data, new look)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        time,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 16,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),

                  14.pw,

                  // Details column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title + status badge row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 14,
                                  color: isDark
                                      ? const Color(0xFFF3F4F6)
                                      : const Color(0xFF1F2937),
                                ),
                              ),
                            ),
                            8.pw,
                            // Status badge — color driven by changeLectureTypeCases
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: typeCase.buttonColor,
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Text(
                                statusLabel,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        14.ph,

                        // Info grid: موعد | مدة | طلاب
                        Row(
                          children: [
                            // موعد المحاضرة
                            Expanded(
                              child: _InfoCell(
                                label: 'موعد المحاضرة',
                                value: time,
                                isDark: isDark,
                              ),
                            ),

                            _Divider(isDark: isDark),

                            // مدة المحاضرة
                            Expanded(
                              child: _InfoCell(
                                label: 'مدة المحاضرة',
                                value: '$duration دقيقة',
                                isDark: isDark,
                              ),
                            ),

                            _Divider(isDark: isDark),

                            // الطلاب — same avatar/name logic as before
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    'الطلاب',
                                    style: MainTextStyle.regularTextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  4.ph,
                                  Builder(
                                    builder: (context) {
                                      final userCount = users.length;

                                      if (userCount > 1) {
                                        // Multiple users → stacked avatars
                                        return Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              width: 52.w,
                                              height: 24.h,
                                              child: Stack(
                                                children: List.generate(
                                                  userCount > 3 ? 3 : userCount,
                                                      (i) => PositionedItem(
                                                    image: users[i].userImage,
                                                    padding: 15.w * i.toDouble(),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            4.pw,
                                            Text(
                                              '$userCount',
                                              style:
                                              MainTextStyle.boldTextStyle(
                                                fontSize: 12,
                                                color:
                                                MainColors.secondaryDark,
                                              ),
                                            ),
                                          ],
                                        );
                                      } else if (userCount == 1) {
                                        // Single user → show name
                                        return Text(
                                          users.first.userName ?? '',
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style:
                                          MainTextStyle.boldTextStyle(
                                            fontSize: 11,
                                            color: isDark
                                                ? const Color(0xFFE5E7EB)
                                                : const Color(0xFF1F2937),
                                          ),
                                        );
                                      } else {
                                        return const SizedBox();
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // ── "Started" extra button (kept from original logic) ──
                        if (statusKey == LectureStatesEnum.started.requestValue)
                          ...[
                            12.ph,
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () =>
                                    openUrl(model?.meetingUrl ?? '', context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: typeCase.buttonColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  padding: EdgeInsets.symmetric(vertical: 10.h),
                                ),
                                child: Text(
                                  statusLabel,
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Small helpers ─────────────────────────────────────────────────────────────

class _InfoCell extends StatelessWidget {
  const _InfoCell({
    required this.label,
    required this.value,
    required this.isDark,
  });
  final String label;
  final String value;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: MainTextStyle.regularTextStyle(
            fontSize: 10,
            color: Colors.grey,
          ),
        ),
        4.ph,
        Text(
          value,
          textAlign: TextAlign.center,
          style: MainTextStyle.boldTextStyle(
            fontSize: 11,
            color: isDark ? const Color(0xFFE5E7EB) : const Color(0xFF1F2937),
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 30.h,
      color: isDark ? Colors.grey.shade800 : const Color(0xFFF3F4F6),
    );
  }
}