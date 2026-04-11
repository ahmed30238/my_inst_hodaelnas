import '../../../domain/entities/activities/show_activity_system/media_entity.dart';
import 'helpers.dart';

class MediaModel {
  static MediaActivityEntity fromJson(Map<String, dynamic> json) {
    final raw = _extractNestedData(json, 'media');

    return MediaActivityEntity(
      id: json['id'] as int? ?? 0,
      folderId: (json['folder_id'] ?? '').toString(),
      programs: parsePrograms(json),
      mediaName: raw['media_name'] as String? ?? '',
      mediaType: _parseMediaType(raw['media_type'] as String?),
      mediaUrl: raw['media_url'] as String? ?? '',
    );
  }

  static Map<String, dynamic> _extractNestedData(
    Map<String, dynamic> json,
    String key,
  ) {
    final value = json[key];
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is List<dynamic> && value.isNotEmpty) {
      final first = value.first;
      if (first is Map<String, dynamic>) {
        return first;
      }
    }
    return {};
  }

  static MediaType _parseMediaType(String? raw) => switch (raw) {
        'image' => MediaType.image,
        'video' => MediaType.video,
        'audio' => MediaType.audio,
        _ => MediaType.unknown,
      };
}