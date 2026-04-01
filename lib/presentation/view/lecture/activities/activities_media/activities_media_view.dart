// import 'package:eazifly/presentation/view/lecture/activities/activities_media/widgets/image_viewer.dart';
// import 'package:eazifly/presentation/view/lecture/activities/activities_media/widgets/video_viewer.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:video_player/video_player.dart';
//
// import '../../../../../core/component/custom_appbar.dart';
// import '../../../../../core/extensions/context.dart';
// import '../../../../../core/helper_methods/helper_methods.dart';
// import '../../../../controller/lecture/lecture_cubit.dart';
// import '../../../../controller/lecture/lecture_state.dart';
// import '../../../../controller/lecture/media_cubit/media_cubit.dart';
//
// class ActivitiesMediaView extends StatefulWidget {
//   final int activityId;
//
//   const ActivitiesMediaView({super.key, required this.activityId});
//
//   @override
//   State<ActivitiesMediaView> createState() => _ActivitiesMediaViewState();
// }
//
// class _ActivitiesMediaViewState extends State<ActivitiesMediaView> {
//   late final LectureCubit lectureCubit;
//   late final MediaCubit mediaCubit;
//
//   @override
//   void initState() {
//     super.initState();
//     lectureCubit = LectureCubit.get(context);
//     mediaCubit = MediaCubit.get(context);
//
//     lectureCubit.getMediaById(
//       activityId: widget.activityId,
//       context: context,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var lang = context.loc!;
//
//     return Scaffold(
//       appBar: CustomAppBar(
//         mainTitle:
//         lectureCubit.getMediaByIdEntity?.data?.mediaName ?? "Media",
//         leadingText: lang.back,
//         isCenterTitle: true,
//         onLeadinTap: () {
//           mediaCubit.reset();
//           back(context);
//         },
//       ),
//       body: BlocConsumer<LectureCubit, LectureState>(
//         listener: (context, state) {
//           if (state is GetMediaByIdSuccessState) {
//             mediaCubit.initialize();
//           }
//         },
//         builder: (context, state) {
//           if (lectureCubit.getMediaByIdLoader) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (state is GetMediaByIdErrorState) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Icons.error_outline, size: 60, color: Colors.red),
//                   const SizedBox(height: 16),
//                   Text(
//                     state.error,
//                     style: const TextStyle(fontSize: 16),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () {
//                       lectureCubit.getMediaById(
//                         activityId: widget.activityId,
//                         context: context,
//                       );
//                     },
//                     child: const Text('إعادة المحاولة'),
//                   ),
//                 ],
//               ),
//             );
//           }
//
//           final media = lectureCubit.getMediaByIdEntity?.data;
//           if (media == null) return const SizedBox.shrink();
//
//           return media.mediaType == 'image'
//               ? ImageViewer(url: media.mediaUrl ?? '')
//               : VideoViewer(url: media.mediaUrl ?? '');
//         },
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     mediaCubit.reset();
//     super.dispose();
//   }
// }