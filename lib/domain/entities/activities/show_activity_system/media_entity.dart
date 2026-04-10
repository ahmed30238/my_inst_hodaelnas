import 'base_activity_entity.dart';

enum MediaType { image, video, audio, unknown }

class MediaActivityEntity extends ActivityEntity {
  final String mediaName;
  final MediaType mediaType;
  final String mediaUrl;

  const MediaActivityEntity({
    required super.id,
    required super.folderId,
    required super.programs,
    required this.mediaName,
    required this.mediaType,
    required this.mediaUrl,
  }) : super(activityType: 'media');
}