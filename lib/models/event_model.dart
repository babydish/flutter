class Event {
  final String id;
  final String subject;
  final DateTime startTime;
  final DateTime endTime;
  final bool isAllDay;
  final String note;
  final String? recurRule;

  Event({
    required this.id,
    required this.subject,
    required this.startTime,
    required this.endTime,
    this.isAllDay = false,
    this.note = '',
    this.recurRule,
  });

  Event copyWith({
    String? id,
    String? subject,
    DateTime? startTime,
    DateTime? endTime,
    bool? isAllDay,
    String? note,
    String? recurRule,
  }) {
    return Event(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isAllDay: isAllDay ?? this.isAllDay,
      note: note ?? this.note,
      recurRule: recurRule ?? this.recurRule,
    );
  }
}

extension EventFormatting on Event {
  String get formattedStartTime {
    return "${startTime.hour}:${startTime.minute.toString().padLeft(2, '0')} ${startTime.day}/${startTime.month}/${startTime.year}";
  }

  String get formattedEndTime {
    return "${endTime.hour}:${endTime.minute.toString().padLeft(2, '0')} ${endTime.day}/${endTime.month}/${endTime.year}";
  }
}
