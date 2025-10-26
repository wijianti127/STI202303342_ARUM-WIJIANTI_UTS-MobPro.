import 'dart:io';
import 'package:flutter/material.dart';
import '../models/event_model.dart';

class EventDetailScreen extends StatelessWidget {
  final EventModel event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(event.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            if (event.imagePath != null)
              Image.file(File(event.imagePath!), height: 200, fit: BoxFit.cover),
            const SizedBox(height: 10),
            Text("Deskripsi: ${event.description}",
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Tanggal: ${event.date.toLocal()}"),
            Text("Waktu: ${event.time}"),
            Text("Kategori: ${event.category}"),
          ],
        ),
      ),
    );
  }
}

