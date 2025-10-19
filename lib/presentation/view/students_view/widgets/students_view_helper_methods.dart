
// void showSearchTypeMenu(BuildContext context, StudentsCubit cubit) {
//   showModalBottomSheet(
//     context: context,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
//     ),
//     builder: (context) => Container(
//       padding: EdgeInsets.all(20.w),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             'البحث بواسطة',
//             style: MainTextStyle.boldTextStyle(fontSize: 18),
//           ),
//           16.ph,
//           ListTile(
//             leading: Icon(
//               Icons.person_outline,
//               color: cubit.studentSearchType == SearchByEnum.name.requestValue
//                   ? MainColors.primary
//                   : null,
//             ),
//             title: Text(
//               SearchByEnum.name.title,
//               style: MainTextStyle.boldTextStyle(fontSize: 14),
//             ),
//             trailing: cubit.studentSearchType == SearchByEnum.name.requestValue
//                 ? Icon(Icons.check, color: MainColors.primary)
//                 : null,
//             onTap: () {
//               cubit.changeStudentSearchType(SearchByEnum.name.requestValue);
//               cubit.searchController.clear();
//
//               back(context);
//               cubit.getMyStudents(context: context);
//             },
//           ),
//           ListTile(
//             leading: Icon(
//               Icons.phone_outlined,
//               color: cubit.studentSearchType == SearchByEnum.phone.requestValue
//                   ? MainColors.primary
//                   : null,
//             ),
//             title: Text(
//               SearchByEnum.phone.title,
//               style: MainTextStyle.boldTextStyle(fontSize: 14),
//             ),
//             trailing: cubit.studentSearchType == SearchByEnum.phone.requestValue
//                 ? Icon(Icons.check, color: MainColors.primary)
//                 : null,
//             onTap: () {
//               cubit.changeStudentSearchType(SearchByEnum.phone.requestValue);
//               cubit.searchController.clear();
//
//               back(context);
//               cubit.getMyStudents(context: context);
//             },
//           ),
//           16.ph,
//         ],
//       ),
//     ),
//   );
// }

// void showSearchTypeMenuForProgramUsers(
//   BuildContext context,
//   CreateNewTestCubit cubit,
// ) {
//   showModalBottomSheet(
//     context: context,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
//     ),
//     builder: (context) => Container(
//       padding: EdgeInsets.all(20.w),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             'البحث بواسطة',
//             style: MainTextStyle.boldTextStyle(fontSize: 18),
//           ),
//           16.ph,
//           ListTile(
//             leading: Icon(
//               Icons.person_outline,
//               color: cubit.studentSearchType == SearchByEnum.name.requestValue
//                   ? MainColors.primary
//                   : null,
//             ),
//             title: Text(
//               SearchByEnum.name.title,
//               style: MainTextStyle.boldTextStyle(fontSize: 14),
//             ),
//             trailing: cubit.studentSearchType == SearchByEnum.name.requestValue
//                 ? Icon(Icons.check, color: MainColors.primary)
//                 : null,
//             onTap: () {
//               cubit.changeStudentSearchType(SearchByEnum.name.requestValue);
//               cubit.searchController.clear();
//
//               back(context);
//               cubit.getProgramUsers();
//             },
//           ),
//           ListTile(
//             leading: Icon(
//               Icons.phone_outlined,
//               color: cubit.studentSearchType == SearchByEnum.phone.requestValue
//                   ? MainColors.primary
//                   : null,
//             ),
//             title: Text(
//               SearchByEnum.phone.title,
//               style: MainTextStyle.boldTextStyle(fontSize: 14),
//             ),
//             trailing: cubit.studentSearchType == SearchByEnum.phone.requestValue
//                 ? Icon(Icons.check, color: MainColors.primary)
//                 : null,
//             onTap: () {
//               cubit.changeStudentSearchType(SearchByEnum.phone.requestValue);
//               cubit.searchController.clear();
//
//               back(context);
//               cubit.getProgramUsers();
//             },
//           ),
//           16.ph,
//         ],
//       ),
//     ),
//   );
// }
