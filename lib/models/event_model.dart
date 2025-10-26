class EventModel {
  String title;
  String description;
  DateTime date;
  String time;
  String category;
  String? imagePath;

  EventModel({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.category,
    this.imagePath,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'date': date.toIso8601String(),
        'time': time,
        'category': category,
        'imagePath': imagePath,
      };

  static EventModel fromJson(Map<String, dynamic> json) => EventModel(
        title: json['title'],
        description: json['description'],
        date: DateTime.parse(json['date']),
        time: json['time'],
        category: json['category'],
        imagePath: json['imagePath'],
      );
}




