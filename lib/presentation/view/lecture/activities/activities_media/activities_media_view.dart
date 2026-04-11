import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/domain/entities/activities/show_activity_system/media_entity.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/lecture/media_cubit/media_cubit.dart';
import 'package:eazifly/presentation/view/lecture/activities/activities_media/widgets/image_viewer.dart';
import 'package:eazifly/presentation/view/lecture/activities/activities_media/widgets/video_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActivitiesMediaView extends StatefulWidget {
  final int activityId;

  const ActivitiesMediaView({super.key, required this.activityId});

  @override
  State<ActivitiesMediaView> createState() => _ActivitiesMediaViewState();
}

class _ActivitiesMediaViewState extends State<ActivitiesMediaView> {
  late final LectureCubit lectureCubit;
  late final MediaCubit mediaCubit;

  @override
  void initState() {
    super.initState();
    lectureCubit = LectureCubit.get(context);
    mediaCubit = MediaCubit.get(context);

    _loadMedia();
  }

  Future<void> _loadMedia() async {
    await lectureCubit.getMediaById(
      activityId: widget.activityId,
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LectureCubit, LectureState>(
      listener: (context, state) {
        if (state is GetMediaByIdSuccessState) {
          mediaCubit.initialize();
        }
        if (state is GetMediaByIdErrorState) {
          delightfulToast(message: state.error, context: context);
        }
      },
      builder: (context, state) {
        final isLoading = lectureCubit.getMediaByIdLoader;
        final media = lectureCubit.mediaActivityEntity;

        return Scaffold(
          appBar: CustomAppBar(
            mainTitle: media?.mediaName ?? 'الوسائط',
            leadingText: context.loc!.back,
            isCenterTitle: true,
            onLeadinTap: () {
              mediaCubit.reset();
              back(context);
            },
          ),
          body: _buildBody(isLoading, media, state),
        );
      },
    );
  }

  Widget _buildBody(bool isLoading, MediaActivityEntity? media, LectureState state) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state is GetMediaByIdErrorState) {
      return _buildErrorState(state.error);
    }

    if (media == null) {
      return _buildEmptyState();
    }

    return _buildMediaContent(media);
  }

  Widget _buildErrorState(String error) {
    return Container(
      color: Colors.black,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              error,
              style: const TextStyle(fontSize: 16, color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadMedia,
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_not_supported, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'لا توجد وسائط',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaContent(MediaActivityEntity media) {
    final isDarkType = media.mediaType == MediaType.video || media.mediaType == MediaType.audio;
    
    return Container(
      color: isDarkType ? Colors.black : Colors.white,
      child: switch (media.mediaType) {
        MediaType.image => ImageViewer(url: media.mediaUrl),
        MediaType.video => VideoViewer(url: media.mediaUrl),
        MediaType.audio => _buildAudioPlayer(media.mediaUrl),
        MediaType.unknown => _buildUnsupportedState(),
      },
    );
  }

  Widget _buildAudioPlayer(String url) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.audiotrack, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'الصوت not supported yet',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildUnsupportedState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.help_outline, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'نوع الوسائط غير مدعوم',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    mediaCubit.reset();
    super.dispose();
  }
}