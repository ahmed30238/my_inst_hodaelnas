import 'package:flutter/material.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'folders_view.dart';

class ActivityNavigator {
  static Future<void> navigate({
    required String activityType,
    required FileItem item,
    required LectureCubit cubit,
    required BuildContext context,
  }) async {
    final handler = _activityHandlers[activityType];
    if (handler != null) {
      await handler(item, cubit, context);
    } else {
      _defaultNavigation(item, context);
    }
  }

  static Future<void> _handleWordWall(
    FileItem item,
    LectureCubit cubit,
    BuildContext context,
  ) async {
    final activityId = int.tryParse(item.id) ?? 0;
    if (activityId <= 0) {
      _defaultNavigation(item, context);
      return;
    }

    await cubit.getWordWallById(activityId: activityId, context: context);
    if (context.mounted && cubit.wordWallEntity != null) {
      Navigator.pushNamed(
        context,
        RoutePaths.wordWallPath,
        arguments: cubit.wordWallEntity!.iframeUrl,
      );
    }
  }

  static Future<void> _handleFlashCard(
    FileItem item,
    LectureCubit cubit,
    BuildContext context,
  ) async {
    final activityId = int.tryParse(item.id) ?? 0;
    if (activityId <= 0) {
      _defaultNavigation(item, context);
      return;
    }

    Navigator.pushNamed(
      context,
      RoutePaths.flashCardPath,
      arguments: activityId,
    );
  }

  static Future<void> _handleMedia(
    FileItem item,
    LectureCubit cubit,
    BuildContext context,
  ) async {
    final activityId = int.tryParse(item.id) ?? 0;
    if (activityId <= 0) {
      _defaultNavigation(item, context);
      return;
    }

    await cubit.getMediaById(activityId: activityId, context: context);
    if (context.mounted && cubit.mediaActivityEntity != null) {
      Navigator.pushNamed(
        context,
        RoutePaths.activitiesMediaPath,
        arguments: activityId,
      );
    }
  }

  static Future<void> _handleFile(
    FileItem item,
    LectureCubit cubit,
    BuildContext context,
  ) async {
    Navigator.pushNamed(context, RoutePaths.filePath);
  }

  static void _defaultNavigation(FileItem item, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('نوع النشاط غير مدعوم')),
    );
  }

  static final Map<String, Future<void> Function(
    FileItem,
    LectureCubit,
    BuildContext,
  )> _activityHandlers = {
    'word_wall': _handleWordWall,
    'flash_card': _handleFlashCard,
    'media': _handleMedia,
    'file': _handleFile,
  };
}