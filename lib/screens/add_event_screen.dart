import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../models/event_model.dart';
import '../utils/file_storage.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _selectedCategory = 'Seminar';
  final List<String> _categories = ['Seminar', 'Ulang Tahun', 'Kegiatan Kampus'];
  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _selectedImage = File(picked.path));
  }

  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (date != null) setState(() => _selectedDate = date);
  }

  void _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) setState(() => _selectedTime = time);
  }

  void _saveEvent() async {
    if (_formKey.currentState!.validate()) {
      final newEvent = EventModel(
        title: _titleController.text,
        description: _descController.text,
        date: _selectedDate ?? DateTime.now(),
        time: _selectedTime?.format(context) ?? "00:00",
        category: _selectedCategory,
        imagePath: _selectedImage?.path,
      );

      final events = await FileStorage.readEvents();
      events.add(newEvent);
      await FileStorage.writeEvents(events);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Event berhasil disimpan!")),
      );

      _formKey.currentState!.reset();
      setState(() {
        _selectedDate = null;
        _selectedTime = null;
        _selectedCategory = 'Seminar';
        _selectedImage = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Judul Event'),
                validator: (value) =>
                    value!.isEmpty ? 'Judul tidak boleh kosong' : null,
              ),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(_selectedDate == null
                        ? 'Pilih Tanggal'
                        : DateFormat('dd MMM yyyy').format(_selectedDate!)),
                  ),
                  IconButton(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.date_range)),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(_selectedTime == null
                        ? 'Pilih Waktu'
                        : _selectedTime!.format(context)),
                  ),
                  IconButton(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.access_time)),
                ],
              ),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories
                    .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedCategory = val!),
                decoration: const InputDecoration(labelText: "Kategori Event"),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.image),
                label: const Text("Pilih Foto Event"),
              ),
              if (_selectedImage != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.file(_selectedImage!, height: 180),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveEvent,
                child: const Text("💾 Simpan Event"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


