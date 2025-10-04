enum LectureStatesEnum { pending, started, ended, finished, missed, canceled }

extension LectureStatesEXtension on LectureStatesEnum {
  String get title => switch (this) {
    LectureStatesEnum.ended => "انتهت",
    LectureStatesEnum.missed => "فائتة",
    LectureStatesEnum.finished => "انتهت",
    LectureStatesEnum.started => "جارية",
    LectureStatesEnum.pending => "قيد الانتظار",
    LectureStatesEnum.canceled => "تم الإلغاء",
  };

  String get requestValue => switch (this) {
    LectureStatesEnum.ended => "ended",
    LectureStatesEnum.missed => "missed",
    LectureStatesEnum.finished => "finished",
    LectureStatesEnum.started => "started",
    LectureStatesEnum.pending => "pending",
    LectureStatesEnum.canceled => "canceled",
  };
}
