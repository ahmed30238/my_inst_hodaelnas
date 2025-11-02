// import 'package:eazifly/core/extensions/num_extentions.dart';
// import 'package:eazifly/core/routes/paths.dart';
// import 'package:eazifly/presentation/view/chat/widgets/chat_item.dart';
// import 'package:flutter/material.dart';
//
// class Chat extends StatelessWidget {
//   const Chat({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.separated(
//       physics: const NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemBuilder: (context, index) => Column(
//         children: [
//           ChatItem(
//             lastMessageContent: "",
//             name: "",
//             profileAvatar: "",
//             time: "",
//             onTap: () {
//               Navigator.pushNamed(
//                 // arguments: ChatsCubit.get(context),
//                 context,
//                 RoutePaths.dmViewPath,
//               );
//             },
//           ),
//           index == 6 ? 16.ph : 0.ph,
//         ],
//       ),
//       itemCount: 6,
//       separatorBuilder: (context, index) => 16.ph,
//     );
//   }
// }
