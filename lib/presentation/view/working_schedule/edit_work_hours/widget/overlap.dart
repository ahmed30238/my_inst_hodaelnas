import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';

class TimeSlotValidator {
  static bool hasOverlap({
    required List<ScheduleRow> existingAppointments,
    required int currentIndex,
    required String newStartTime,
    required String newEndTime,
  }) {
    try {
      // Parse the new time slot
      final newSlot = _parseTimeSlot(newStartTime, newEndTime);
      if (!newSlot.isValid) return true; // Invalid time range counts as overlap

      // Check against all other appointments
      for (int i = 0; i < existingAppointments.length; i++) {
        if (i == currentIndex) continue; // Skip comparing with itself

        final existingSlot = _parseTimeSlot(
          existingAppointments[i].startTime ?? '',
          existingAppointments[i].endTime ?? '',
        );

        if (!existingSlot.isValid) continue; // Skip invalid existing slots

        // Check for overlap
        if (newSlot.start.isBefore(existingSlot.end) && 
            newSlot.end.isAfter(existingSlot.start)) {
          return true; // Overlap found
        }
      }
      return false; // No overlaps found
    } catch (e) {
      print('Error in overlap validation: $e');
      return true; // Default to true if parsing fails
    }
  }

  static TimeSlot _parseTimeSlot(String startTime, String endTime) {
    final startParts = startTime.split(':');
    final endParts = endTime.split(':');
    
    final now = DateTime.now();
    return TimeSlot(
      DateTime(now.year, now.month, now.day, 
              int.parse(startParts[0]), int.parse(startParts[1])),
      DateTime(now.year, now.month, now.day, 
              int.parse(endParts[0]), int.parse(endParts[1])),
    );
  }
}

class TimeSlot {
  final DateTime start;
  final DateTime end;
  
  TimeSlot(this.start, this.end);
  
  bool get isValid => start.isBefore(end);
}
