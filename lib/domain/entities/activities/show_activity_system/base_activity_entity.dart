abstract class ActivityEntity {
  final int id;
  final String activityType;
  final String folderId;
  final List<ProgramEntity> programs;

  const ActivityEntity({
    required this.id,
    required this.activityType,
    required this.folderId,
    required this.programs,
  });

  bool get isFlashCard => activityType == ActivityTypes.flashCard;
  bool get isWordWall => activityType == ActivityTypes.wordWall;
  bool get isMedia => activityType == ActivityTypes.media;

  T cast<T extends ActivityEntity>() {
    if (this is T) return this as T;
    throw TypeError();
  }

  T? tryCast<T extends ActivityEntity>() {
    if (this is T) return this as T;
    return null;
  }
}

class ProgramEntity {
  final int id;
  final String name;

  const ProgramEntity({required this.id, required this.name});

  factory ProgramEntity.fromJson(Map<String, dynamic> json) {
    return ProgramEntity(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
    );
  }
}

class ActivityTypes {
  static const String flashCard = 'flash_card';
  static const String wordWall = 'word_wall';
  static const String media = 'media';

  static const List<String> all = [flashCard, wordWall, media];

  static bool isSupported(String type) => all.contains(type);

  static String getLabel(String type) => switch (type) {
        flashCard => 'البطاقات التعليمية',
        wordWall => 'جدار الكلمات',
        media => 'الوسائط',
        _ => 'نشاط',
      };

  static String getIcon(String type) => switch (type) {
        flashCard => 'style',
        wordWall => 'grid_on',
        media => 'play_circle_outline',
        _ => 'description',
      };
}