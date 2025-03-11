// import 'package:eazifly/core/component/custom_appbar.dart';
// import 'package:eazifly/core/extensions/num_extentions.dart';
// import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
// import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class QuestionBank extends StatelessWidget {
//   const QuestionBank({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var cubit = CreateNewTestCubit.get(context);

//     return Scaffold(
//       appBar: CustomAppBar(
//         mainTitle: "بنك الأسئلة",
//         onLeadinTap: () => Navigator.pop(context),
//         leadingText: "عودة",
//         leadingIcon: Icons.arrow_back_ios,
//       ),
//       body: BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
//         builder: (context, state) => ListView(
//           physics: const BouncingScrollPhysics(),
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           children: [
//             32.ph,
//             Expanded(
//               child: cubit.screens[cubit.stepperIndex],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // class StepperItem extends StatelessWidget {
// //   final bool isSelected;

// //   const StepperItem({super.key, required this.isSelected});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       height: 4.h,
// //       width: 80.w,
// //       color: isSelected ? Colors.black : Colors.grey,
// //     );
// //   }
// // }
