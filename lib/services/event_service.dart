import 'package:localstore/localstore.dart';
import '../models/event_model.dart';

class EventService {
  late final db = Localstore.instance;

  Future<void> saveEvent(Event event) async {
    await db.collection('events').doc(event.id).set({
      'id': event.id,
      'subject': event.subject,
      'startTime': event.startTime.toIso8601String(),
      'endTime': event.endTime.toIso8601String(),
      'isAllDay': event.isAllDay,
      'note': event.note,
      'recurRule': event.recurRule,
    });
  }

  Future<List<Event>> getEvents() async {
    final data = await db.collection('events').get();
    
    if (data == null) return [];
    
    return data.values.toList().map((item) {
      return Event(
        id: item['id'] as String,
        subject: item['subject'] as String,
        startTime: DateTime.parse(item['startTime'] as String),
        endTime: DateTime.parse(item['endTime'] as String),
        isAllDay: item['isAllDay'] as bool? ?? false,
        note: item['note'] as String? ?? '',
        recurRule: item['recurRule'] as String?,
      );
    }).toList();
  }

  Future<void> deleteEvent(String eventId) async {
    await db.collection('events').doc(eventId).delete();
  }

  String generateRandomId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
