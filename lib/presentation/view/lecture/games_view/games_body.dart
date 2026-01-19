import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/domain/entities/get_games_entity.dart';
import 'package:eazifly/presentation/view/lecture/activities/folders_view.dart';
// import 'package:eazifly/presentation/view/lecture/games_view/widgets/flip_card_widget.dart';
// import 'package:eazifly/presentation/view/lecture/games_view/widgets/flip_card_widget.dart';
import 'package:eazifly/presentation/view/lecture/games_view/widgets/i_frame_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/games/get_games_model.dart';

class GamesBody extends StatelessWidget {
  final GetAllActivityFoldersEntity? getAllActivityFoldersEntity;
  // final ScrollController scrollController;
  // final List<GamesModel> availableCategories;
  // final GamesModel? selectedCategory;
  // final Function(GamesModel?) onCategorySelected;
  // final Function() onClearFilter;
  // final List<GamesDatumModel> filteredGames;
  // final bool isLoadingMore;

  const GamesBody({
    super.key,
    this.getAllActivityFoldersEntity,
    // required this.scrollController,
    // required this.availableCategories,
    // this.selectedCategory,
    // required this.onCategorySelected,
    // required this.onClearFilter,
    // required this.filteredGames,
    // this.isLoadingMore = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Activities View Under Development",
        style: MainTextStyle.boldTextStyle(
          fontSize: 18,
          color: MainColors.onSecondary,
        ),
      ),
    );
    // GoogleDriveUI(
    //   getAllActivityFoldersEntity: getAllActivityFoldersEntity,
    // );
    // Column(
    //   children: [
    //     // FlipCardWidget()
    //     // Text("cdsfdsfsdcsd"),
    //     // _buildFilterSection(),
    //     // 10.ph,
    //     // Expanded(
    //     //   child: filteredGames.isEmpty
    //     //       ? _buildEmptyState()
    //     //       : ListView.builder(
    //     //           controller: scrollController,
    //     //           physics: const BouncingScrollPhysics(),
    //     //           padding: EdgeInsets.symmetric(horizontal: 16.w),
    //     //           itemCount: filteredGames.length + (isLoadingMore ? 1 : 0),
    //     //           itemBuilder: (context, index) {
    //     //             // Loading indicator at the end
    //     //             if (index == filteredGames.length) {
    //     //               return _buildLoadingMoreIndicator();
    //     //             }

    //     //             final item = filteredGames[index];
    //     //             return Padding(
    //     //               padding: EdgeInsets.only(
    //     //                 bottom: index == filteredGames.length - 1 ? 0 : 20.h,
    //     //               ),
    //     //               child: _buildGameCard(item),
    //     //             );
    //     //           },
    //     //         ),
    //     // ),
    //   ],
    // );
  }
}
//   Widget _buildFilterSection() {
//     return Container(
//       height: 50.h,
//       padding: EdgeInsets.symmetric(horizontal: 16.w),
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         children: [
//           // "الكل" Chip
//           _buildFilterChip(
//             label: 'الكل',
//             count: getGamesEntity?.data?.length ?? 0,
//             isSelected: selectedCategory == null,
//             onTap: onClearFilter,
//           ),
//           10.pw,

//           ...availableCategories.map((category) {
//             int gamesCount = _getCategoryGamesCount(category);
//             return Padding(
//               padding: EdgeInsets.only(left: 10.w),
//               child: _buildFilterChip(
//                 label: category.title ?? 'بدون عنوان',
//                 count: gamesCount,
//                 isSelected: selectedCategory?.id == category.id,
//                 onTap: () {
//                   // Toggle: if already selected, clear filter
//                   if (selectedCategory?.id == category.id) {
//                     onClearFilter();
//                   } else {
//                     onCategorySelected(category);
//                   }
//                 },
//               ),
//             );
//           }),
//         ],
//       ),
//     );
//   }

//   Widget _buildFilterChip({
//     required String label,
//     required int count,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
//         decoration: BoxDecoration(
//           color: isSelected ? MainColors.primary : MainColors.inputFill,
//           borderRadius: BorderRadius.circular(25.r),
//           border: Border.all(
//             color: isSelected ? MainColors.primary : MainColors.inputFill,
//             width: 2.w,
//           ),
//           boxShadow: isSelected
//               ? [
//                   BoxShadow(
//                     color: MainColors.primary.withValues(alpha: 0.3),
//                     blurRadius: 8.r,
//                     offset: Offset(0, 4.h),
//                   ),
//                 ]
//               : null,
//         ),
//         child: Center(
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 label,
//                 style: MainTextStyle.mediumTextStyle(
//                   fontSize: 14,
//                   color: isSelected ? Colors.white : MainColors.onSecondary,
//                 ),
//               ),
//               4.pw,
//               Text(
//                 '($count)',
//                 style: MainTextStyle.regularTextStyle(
//                   fontSize: 12,
//                   color: isSelected
//                       ? Colors.white.withValues(alpha: 0.8)
//                       : MainColors.onSecondary.withValues(alpha: 0.6),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildGameCard(GamesDatumModel game) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Game Title
//         Text(
//           game.title ?? "",
//           style: MainTextStyle.boldTextStyle(
//             fontSize: 16,
//             color: MainColors.onSecondary,
//           ),
//         ),

//         // Category Badge (optional)
//         if (game.category != null && selectedCategory == null) ...[
//           6.ph,
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
//             decoration: BoxDecoration(
//               color: MainColors.primary.withValues(alpha: 0.1),
//               borderRadius: BorderRadius.circular(12.r),
//               border: Border.all(
//                 color: MainColors.primary.withValues(alpha: 0.3),
//                 width: 1.w,
//               ),
//             ),
//             child: Text(
//               game.category!.title ?? 'بدون تصنيف',
//               style: MainTextStyle.regularTextStyle(
//                 fontSize: 12,
//                 color: MainColors.primary,
//               ),
//             ),
//           ),
//         ],

//         10.ph,
//         if (game.iframeUrl != null)
//           HtmlIframeWidget(iframeUrl: game.iframeUrl!),
//       ],
//     );
//   }

//   Widget _buildLoadingMoreIndicator() {
//     return Center(
//       child: Padding(
//         padding: EdgeInsets.symmetric(vertical: 20.h),
//         child: CircularProgressIndicator(
//           valueColor: AlwaysStoppedAnimation<Color>(MainColors.primary),
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.games_outlined, size: 80.r, color: MainColors.inputFill),
//           20.ph,
//           Text(
//             selectedCategory == null
//                 ? 'لا توجد انشطة متاحة'
//                 : 'لا توجد انشطة في هذا التصنيف',
//             style: MainTextStyle.mediumTextStyle(
//               fontSize: 18,
//               color: MainColors.onSecondary.withValues(alpha: 0.6),
//             ),
//           ),
//           10.ph,
//           Text(
//             selectedCategory == null
//                 ? 'لم يتم إضافة أي انشطة بعد'
//                 : 'جرب اختيار تصنيف آخر',
//             style: MainTextStyle.regularTextStyle(
//               fontSize: 14,
//               color: MainColors.onSecondary.withValues(alpha: 0.4),
//             ),
//           ),
//           if (selectedCategory != null) ...[
//             20.ph,
//             ElevatedButton.icon(
//               onPressed: onClearFilter,
//               icon: Icon(Icons.clear_all, size: 18.r),
//               label: Text('عرض كل الانشطة'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: MainColors.primary,
//                 foregroundColor: Colors.white,
//                 padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(25.r),
//                 ),
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   int _getCategoryGamesCount(GamesModel category) {
//     if (getGamesEntity?.data == null) return 0;

//     return getGamesEntity!.data!.where((game) {
//       return game.category?.id == category.id;
//     }).length;
//   }
// }
