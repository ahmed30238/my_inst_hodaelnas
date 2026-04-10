import '../../../domain/entities/activities/show_activity_system/media_entity.dart';
import 'helpers.dart';


class MediaModel {
  static MediaActivityEntity fromJson(Map<String, dynamic> json) {
    final raw = (json['media'] as List<dynamic>? ?? []);
    final media = raw.isNotEmpty
        ? raw.first as Map<String, dynamic>
        : <String, dynamic>{};

    return MediaActivityEntity(
      id: json['id'] as int,
      folderId: json['folder_id'].toString(),
      programs: parsePrograms(json),
      mediaName: media['media_name'] as String? ?? '',
      mediaType: _parseMediaType(media['media_type'] as String?),
      mediaUrl: media['media_url'] as String? ?? '',
    );
  }

  static MediaType _parseMediaType(String? raw) => switch (raw) {
    'image' => MediaType.image,
    'video' => MediaType.video,
    'audio' => MediaType.audio,
    _ => MediaType.unknown,
  };
}