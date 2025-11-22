import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import '../l10n/app_localizations.dart';
import '../models/event_model.dart';
import '../models/event_datasource.dart';
import '../services/event_service.dart';
import '../main.dart'; // Quan trọng: Import main để dùng MyApp.setLocale
import 'event_detail_view.dart';

class EventView extends StatefulWidget {
  const EventView({Key? key}) : super(key: key);

  @override
  State<EventView> createState() => _EventViewState();
}

class _EventViewState extends State<EventView> {
  late CalendarController calendarController;
  late EventService eventService;
  List<Event> events = [];

  @override
  void initState() {
    super.initState();
    calendarController = CalendarController();
    eventService = EventService();
    calendarController.view = CalendarView.day;
    _loadEvents();
  }

  void _loadEvents() async {
    final loadedEvents = await eventService.getEvents();
    setState(() {
      events = loadedEvents;
    });
  }

  IconData _getCalendarViewIcon(CalendarView view) {
    switch (view) {
      case CalendarView.day:
        return Icons.calendar_view_day_outlined;
      case CalendarView.week:
        return Icons.calendar_view_week_outlined;
      case CalendarView.workWeek:
        return Icons.calendar_view_day;
      case CalendarView.month:
        return Icons.calendar_view_month_outlined;
      case CalendarView.schedule:
        return Icons.schedule;
      default:
        return Icons.calendar_today_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.appTitle),
        actions: [
          // --- NÚT ĐỔI NGÔN NGỮ (Đã thêm mới) ---
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            tooltip: 'Change Language',
            onSelected: (Locale locale) {
              MyApp.setLocale(context, locale);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: Locale('vi'),
                child: Row(
                  children: [
                    Text('🇻🇳 Tiếng Việt'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: Locale('en'),
                child: Row(
                  children: [
                    Text('🇺🇸 English'),
                  ],
                ),
              ),
            ],
          ),
          // --------------------------------------

          // Nút đổi chế độ xem lịch
          PopupMenuButton(
            itemBuilder: (context) => [
              for (final view in CalendarView.values)
                PopupMenuItem(
                  value: view,
                  child: Row(
                    children: [
                      Icon(_getCalendarViewIcon(view)),
                      const SizedBox(width: 8),
                      Text(view.name),
                    ],
                  ),
                ),
            ],
            onSelected: (view) {
              setState(() => calendarController.view = view);
            },
            child: const Icon(Icons.more_vert),
          ),

          // Nút về ngày hôm nay
          IconButton(
            icon: const Icon(Icons.today),
            onPressed: () {
              calendarController.displayDate = DateTime.now();
            },
          ),

          // Nút làm mới dữ liệu
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadEvents,
          ),
        ],
      ),
      body: SfCalendar(
        controller: calendarController,
        dataSource: EventDataSource(events),
        monthViewSettings: const MonthViewSettings(
          appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
        ),
        // Nhấn giữ để thêm sự kiện mới
        onLongPress: (details) {
          if (details.targetElement == CalendarElement.calendarCell) {
            final newEvent = Event(
              id: eventService.generateRandomId(),
              subject: 'New Event',
              startTime: details.date ?? DateTime.now(),
              endTime: (details.date ?? DateTime.now()).add(
                const Duration(hours: 1),
              ),
            );

            Navigator.of(context)
                .push(
              MaterialPageRoute(
                builder: (context) => EventDetailView(event: newEvent),
              ),
            )
                .then((result) {
              if (result != null && result != 'deleted') {
                _loadEvents();
              }
            });
          }
        },
        // Nhấn một lần để sửa sự kiện
        onTap: (details) {
          if (details.appointments != null &&
              details.appointments!.isNotEmpty) {
            final appointment = details.appointments![0];
            // Tìm event gốc từ ID của appointment
            final event = events.firstWhere(
              (e) => e.id == appointment.id,
              orElse: () => events.first, // Fallback an toàn
            );

            Navigator.of(context)
                .push(
              MaterialPageRoute(
                builder: (context) => EventDetailView(event: event),
              ),
            )
                .then((result) {
              if (result != null) {
                _loadEvents();
              }
            });
          }
        },
      ),
    );
  }
}
