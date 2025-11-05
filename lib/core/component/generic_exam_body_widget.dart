// // النسخة العامة Generic
// import 'package:eazifly/core/component/custom_animation.dart';
// import 'package:eazifly/core/enums/student_success_status.dart';
// import 'package:eazifly/core/images/my_images.dart';
// import 'package:eazifly/core/theme/colors/main_colors.dart';
// import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
// import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
// import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_training.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lottie/lottie.dart';

// class GeneralExamBodyWidget<T> extends StatelessWidget {
//   final List<T> items;
//   final String Function(T) titleExtractor;
//   final String Function(T) subTitleExtractor;
//   final void Function(T)? onItemTap;
//   final Widget Function(T, int)? trailingBuilder;
//   final String emptyMessage;
//   final double? separatorPadding;
//   final String? iconPath;

//   const GeneralExamBodyWidget({
//     super.key,
//     required this.items,
//     required this.titleExtractor,
//     required this.subTitleExtractor,
//     this.onItemTap,
//     this.trailingBuilder,
//     this.emptyMessage = "لا يوجد عناصر",
//     this.separatorPadding,
//     this.iconPath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     if (items.isEmpty) {
//       return Column(
//         children: [
//           LottieBuilder.asset(
//             CustomAnimation.noData,
//             height: 300.h,
//             width: 300.w,
//           ),
//           Center(
//             child: Text(
//               emptyMessage,
//               style: MainTextStyle.boldTextStyle(fontSize: 16).copyWith(
//                 color: MainColors.black,
//               ),
//             ),
//           ),
//         ],
//       );
//     }

//     return ListView.separated(
//       physics: const NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: items.length,
//       itemBuilder: (context, index) {
//         final item = items[index];
//         return Column(
//           children: [
//             CustomListTile(
//               onTap: () => onItemTap?.call(item),
//               iconContainerColor: MainColors.white,
//               title: titleExtractor(item),
//               subTitle: subTitleExtractor(item),
//               trailing: trailingBuilder?.call(item, index) ??
//                   ExamBodyCustomTrailing(
//                     status: StudentStatus.acceptable,
//                     isNewStudent: index == 0,
//                   ),
//               icon: iconPath ?? MyImages.drawerSett,
//             ),
//             if (index == items.length - 1) SizedBox(height: 16.h),
//           ],
//         );
//       },
//       separatorBuilder: (context, index) => SizedBox(
//         height: separatorPadding ?? 16.h,
//       ),
//     );
//   }
// }

// // // النسخة المخصصة للامتحانات
// // class QuizExamBodyWidget extends StatelessWidget {
// //   final GetUserQuizzesEntities model;
// //   final double? separatorPadding;
// //   final void Function(QuizEntity)? onQuizTap;

// //   const QuizExamBodyWidget({
// //     super.key,
// //     required this.model,
// //     this.separatorPadding,
// //     this.onQuizTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return ExamBodyWidget<QuizEntity>(
// //       items: model.data ?? [],
// //       titleExtractor: (quiz) => quiz.level ?? "بدون مستوى",
// //       subTitleExtractor: (quiz) => quiz.numberOfQuestions?.toString() ?? "0",
// //       onItemTap: onQuizTap,
// //       emptyMessage: "لا يوجد امتحانات",
// //       separatorPadding: separatorPadding,
// //       trailingBuilder: (quiz, index) => ExamBodyCustomTrailing(
// //         status: StudentStatus.acceptable,
// //         isNewStudent: index == 0,
// //       ),
// //     );
// //   }
// // }

// // // مثال للتسليمات باستخدام نفس الـ Generic Widget
// // class DeliveryExamBodyWidget extends StatelessWidget {
// //   final List<AssignmentEntity> assignments;
// //   final double? separatorPadding;
// //   final void Function(AssignmentEntity)? onAssignmentTap;

// //   const DeliveryExamBodyWidget({
// //     super.key,
// //     required this.assignments,
// //     this.separatorPadding,
// //     this.onAssignmentTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return ExamBodyWidget<AssignmentEntity>(
// //       items: assignments,
// //       titleExtractor: (assignment) => assignment.title ?? "بدون عنوان",
// //       subTitleExtractor: (assignment) => assignment.description ?? "بدون وصف",
// //       onItemTap: onAssignmentTap,
// //       emptyMessage: "لا يوجد تسليمات",
// //       separatorPadding: separatorPadding,
// //       trailingBuilder: (assignment, index) => DeliveriesBodyWidgetTrailing(
// //         state: index == 0
// //             ? DeliverStatus.deliverDone
// //             : index == 1
// //                 ? DeliverStatus.deliverUnderReview
// //                 : DeliverStatus.notDelivered,
// //         isDelivered: index == 0,
// //       ),
// //     );
// //   }
// // }

// // الاستخدام
// // للامتحانات
// // QuizExamBodyWidget(
// //   model: getUserQuizzesEntities,
// //   onQuizTap: (quiz) {
// //     // Handle quiz tap
// //     print("Quiz tapped: ${quiz.level}");
// //   },
// // )

// // للتسليمات
// // DeliveryExamBodyWidget(
// //   assignments: getSessionAssignmentsEntities?.data ?? [],
// //   onAssignmentTap: (assignment) {
// //     // Handle assignment tap
// //     print("Assignment tapped: ${assignment.title}");
// //   },
// // )

// // // أو استخدام مباشر للـ Generic Widget
// // ExamBodyWidget<MyCustomEntity>(
// //   items: myCustomItems,
// //   titleExtractor: (item) => item.name,
// //   subTitleExtractor: (item) => item.description,
// //   emptyMessage: "لا يوجد عناصر مخصصة",
// //   onItemTap: (item) {
// //     // Handle custom item tap
// //   },
// //   trailingBuilder: (item, index) => Icon(Icons.arrow_forward),
// // )
