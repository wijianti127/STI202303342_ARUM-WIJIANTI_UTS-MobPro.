import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/event_model.dart';

class FileStorage {
  static Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  static Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/events.json');
  }

  static Future<List<EventModel>> readEvents() async {
    try {
      final file = await _localFile;
      if (!await file.exists()) return [];
      final contents = await file.readAsString();
      final List<dynamic> data = jsonDecode(contents);
      return data.map((e) => EventModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  static Future<void> writeEvents(List<EventModel> events) async {
    final file = await _localFile;
    final data = events.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(data));
  }
}


