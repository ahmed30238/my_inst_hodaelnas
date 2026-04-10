import 'base_activity_entity.dart';

class WordWallEntity extends ActivityEntity {
  final String title;
  final String iframeUrl;

  const WordWallEntity({
    required super.id,
    required super.folderId,
    required super.programs,
    required this.title,
    required this.iframeUrl,
  }) : super(activityType: 'word_wall');
}