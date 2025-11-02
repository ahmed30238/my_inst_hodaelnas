import 'dart:developer';

class TimeSlotValidator {
  static bool hasOverlap({
    required List<dynamic> existingAppointments,
    required int currentIndex,
    required String newStartTime,
    required String newEndTime,
  }) {
    try {
      final newSlot = _parseTimeSlot(newStartTime, newEndTime);
      if (!newSlot.isValid) return true;

      for (int i = 0; i < existingAppointments.length; i++) {
        if (i == currentIndex) continue;

        final start = existingAppointments[i].startTime ?? '';
        final end = existingAppointments[i].endTime ?? '';

        final existingSlot = _parseTimeSlot(start, end);

        if (!existingSlot.isValid) continue;

        if (newSlot.start.isBefore(existingSlot.end) &&
            newSlot.end.isAfter(existingSlot.start)) {
          return true;
        }
      }
      return false;
    } catch (e) {
      log('Error in overlap validation: $e');
      return true;
    }
  }

  static TimeSlot _parseTimeSlot(String startTime, String endTime) {
    final startParts = startTime.split(':');
    final endParts = endTime.split(':');

    final now = DateTime.now();
    return TimeSlot(
      DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(startParts[0]),
        int.parse(startParts[1]),
      ),
      DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(endParts[0]),
        int.parse(endParts[1]),
      ),
    );
  }
}

class TimeSlot {
  final DateTime start;
  final DateTime end;

  TimeSlot(this.start, this.end);

  bool get isValid => start.isBefore(end);
}
