import 'package:flutter/material.dart';
import 'screens/event_list_screen.dart';
import 'screens/add_event_screen.dart';
import 'screens/media_screen.dart';

void main() {
  runApp(const EventPlannerApp());
}

class EventPlannerApp extends StatefulWidget {
  const EventPlannerApp({super.key});

  @override
  State<EventPlannerApp> createState() => _EventPlannerAppState();
}

class _EventPlannerAppState extends State<EventPlannerApp> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    EventListScreen(),
    AddEventScreen(),
    MediaScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Event Planner App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Event Planner App'),
        ),
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.list), label: 'Daftar Event'),
            BottomNavigationBarItem(
                icon: Icon(Icons.add), label: 'Tambah Event'),
            BottomNavigationBarItem(
                icon: Icon(Icons.image), label: 'Media'),
          ],
        ),
      ),
    );
  }
}

