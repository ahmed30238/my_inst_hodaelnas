// import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
// import 'package:eazifly/data/models/general_models/program_model.dart';
// import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
// import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/titled_dropdown.dart';
// import 'package:flutter/material.dart';
// import 'package:quick_log/quick_log.dart';
//
// class ProgramDropDownWidget extends StatelessWidget {
//   const ProgramDropDownWidget({
//     super.key,
//     required this.programs,
//     required this.cubit,
//   });
//
//   final List<GeneralProgramModel>? programs;
//   final CreateTestFromBeginningCubit cubit;
//
//   @override
//   Widget build(BuildContext context) {
//     return TitledDropDownField(
//       onChanged: (p0) {},
//       // validator: (value) => value == null ? 'program required' : null,
//       items: List.generate(
//         programs!.length,
//         (index) {
//           Logger logger = const Logger("ProgramDropDownWidgetLogger");
//           return DropdownMenuItem(
//             enabled: true,
//             onTap: () {
//               logger.info(programs![index].id);
//               cubit.programIdMethod(programs![index].id ?? 0);
//             },
//             value: programs![index].id,
//             child: Align(
//               alignment: Alignment.center,
//               child: Text(
//                 programs![index].title ?? "",
//                 style: MainTextStyle.boldTextStyle(
//                   fontSize: 15,
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//       hintText: "أختر البرنامج",
//       title: "أختر البرنامج التابع لهذا الإختبار",
//     );
//   }
// }
