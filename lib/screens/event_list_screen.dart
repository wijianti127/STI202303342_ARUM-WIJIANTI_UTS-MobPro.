import 'dart:io';
import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../utils/file_storage.dart';
import 'event_detail_screen.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  List<EventModel> events = [];

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    final loaded = await FileStorage.readEvents();
    setState(() => events = loaded);
  }

  Future<void> _deleteEvent(int index) async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Event"),
        content: const Text("Yakin ingin menghapus event ini?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal")),
          TextButton(
            onPressed: () async {
              events.removeAt(index);
              await FileStorage.writeEvents(events);
              setState(() {});
              Navigator.pop(context);
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _loadEvents,
        child: ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, index) {
            final event = events[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: event.imagePath != null
                    ? Image.file(File(event.imagePath!),
                        width: 60, height: 60, fit: BoxFit.cover)
                    : const Icon(Icons.event),
                title: Text(event.title),
                subtitle: Text(
                    "${event.category} • ${event.date.toLocal().toString().split(' ')[0]}"),
                trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteEvent(index)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => EventDetailScreen(event: event)),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

