import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/event_model.dart';
import '../services/event_service.dart';

class EventDetailView extends StatefulWidget {
  final Event event;

  const EventDetailView({
    Key? key,
    required this.event,
  }) : super(key: key);

  @override
  State<EventDetailView> createState() => _EventDetailViewState();
}

class _EventDetailViewState extends State<EventDetailView> {
  late TextEditingController subjectController;
  late TextEditingController noteController;
  late DateTime startTime;
  late DateTime endTime;
  late bool isAllDay;
  final eventService = EventService();

  @override
  void initState() {
    super.initState();
    subjectController = TextEditingController(text: widget.event.subject);
    noteController = TextEditingController(text: widget.event.note);
    startTime = widget.event.startTime;
    endTime = widget.event.endTime;
    isAllDay = widget.event.isAllDay;
  }

  @override
  void dispose() {
    subjectController.dispose();
    noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime(bool isStart) async {
    final date = await showDatePicker(
      context: context,
      initialDate: isStart ? startTime : endTime,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (date != null && mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(
          isStart ? startTime : endTime,
        ),
      );

      if (time != null && mounted) {
        setState(() {
          final newDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
          if (isStart) {
            startTime = newDateTime;
          } else {
            endTime = newDateTime;
          }
        });
      }
    }
  }

  void _saveEvent() async {
    final updatedEvent = widget.event.copyWith(
      subject: subjectController.text,
      note: noteController.text,
      startTime: startTime,
      endTime: endTime,
      isAllDay: isAllDay,
    );

    await eventService.saveEvent(updatedEvent);
    if (mounted) {
      Navigator.of(context).pop(updatedEvent);
    }
  }

  void _deleteEvent() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.deleteEvent),
        content: const Text('Bạn có chắc muốn xóa sự kiện này?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await eventService.deleteEvent(widget.event.id);
              if (mounted) {
                Navigator.pop(context, 'deleted');
              }
            },
            child: Text(AppLocalizations.of(context)!.delete),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.editEvent),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: subjectController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.eventTitle,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: Text(AppLocalizations.of(context)!.startTime),
                subtitle: Text(widget.event.formattedStartTime),
                onTap: () => _pickDateTime(true),
              ),
              if (!isAllDay)
                ListTile(
                  title: Text(AppLocalizations.of(context)!.endTime),
                  subtitle: Text(widget.event.formattedEndTime),
                  onTap: () => _pickDateTime(false),
                ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: Text(AppLocalizations.of(context)!.allDay),
                value: isAllDay,
                onChanged: (value) {
                  setState(() => isAllDay = value ?? false);
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: noteController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.note,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _saveEvent,
                    child: Text(AppLocalizations.of(context)!.save),
                  ),
                  if (widget.event.id.isNotEmpty)
                    ElevatedButton(
                      onPressed: _deleteEvent,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: Text(AppLocalizations.of(context)!.delete),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
