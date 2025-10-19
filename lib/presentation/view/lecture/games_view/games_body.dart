import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_games_entity.dart';
import 'package:eazifly/presentation/view/lecture/games_view/widgets/i_frame_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/games/get_games_model.dart';

class GamesBody extends StatelessWidget {
  final GetGamesEntity? getGamesEntity;
  final ScrollController scrollController;
  final List<String> availableTitles;
  final String? selectedTitle;
  final Function(String?) onTitleSelected;
  final Function() onClearFilter;
  final List<GamesDatumModel> filteredGames;

  const GamesBody({
    super.key,
    this.getGamesEntity,
    required this.scrollController,
    required this.availableTitles,
    this.selectedTitle,
    required this.onTitleSelected,
    required this.onClearFilter,
    required this.filteredGames,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ✅ الفلتر ثابت أعلى الصفحة
        _buildFilterSection(),
        10.ph,

        // ✅ باقي الصفحة تسكرول فقط
        Expanded(
          child: filteredGames.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
            controller: scrollController,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: filteredGames.length,
            itemBuilder: (context, index) {
              final item = filteredGames[index];
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == filteredGames.length - 1 ? 0 : 20.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title ?? "",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 16,
                        color: MainColors.onSecondary,
                      ),
                    ),
                    10.ph,
                    if (item.iframeUrl != null)
                      HtmlIframeWidget(iframeUrl: item.iframeUrl!),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFilterSection() {
    return Container(
      height: 50.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildFilterChip(
            label: 'الكل',
            isSelected: selectedTitle == null,
            onTap: onClearFilter,
          ),
          10.pw,
          ...availableTitles.map((title) {
            return Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: _buildFilterChip(
                label: title,
                isSelected: selectedTitle == title,
                onTap: () => onTitleSelected(title),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? MainColors.primary : MainColors.inputFill,
          borderRadius: BorderRadius.circular(25.r),
          border: Border.all(
            color: isSelected ? MainColors.primary : MainColors.inputFill,
            width: 2.w,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: MainColors.primary.withValues(alpha: 0.3),
              blurRadius: 8.r,
              offset: Offset(0, 4.h),
            ),
          ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: isSelected ? Colors.white : MainColors.onSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.games_outlined,
            size: 80.r,
            color: MainColors.inputFill,
          ),
          20.ph,
          Text(
            'لا توجد ألعاب متاحة',
            style: MainTextStyle.mediumTextStyle(
              fontSize: 18,
              color: MainColors.onSecondary.withValues(alpha: 0.6),
            ),
          ),
          10.ph,
          Text(
            'جرب اختيار فلتر آخر',
            style: MainTextStyle.regularTextStyle(
              fontSize: 14,
              color: MainColors.onSecondary.withValues(alpha: 0.4),
            ),
          ),
        ],
      ),
    );
  }
}
