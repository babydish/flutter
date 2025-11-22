import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'event_model.dart';

class EventDataSource extends CalendarDataSource {
  EventDataSource(List<Event> events) {
    appointments = events.map((event) {
      return Appointment(
        id: event.id,
        startTime: event.startTime,
        endTime: event.endTime,
        subject: event.subject,
        notes: event.note,
        isAllDay: event.isAllDay,
      );
    }).toList();
  }
}
