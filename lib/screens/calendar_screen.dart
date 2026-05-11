import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  Map<DateTime, List<Map<String, dynamic>>> scheduledPosts = {
    DateTime.now(): [
      {
        "content": "Launch product 🚀",
        "platform": "Instagram",
        "time": "14:00",
      },
      {"content": "Promo Facebook", "platform": "Facebook", "time": "16:00"},
    ],
  };

  List<Map<String, dynamic>> _getEventsForDay(DateTime day) {
    return scheduledPosts[DateTime(day.year, day.month, day.day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(title: const Text("Content Calendar"), centerTitle: true),

      body: Column(
        children: [
          // 📅 CALENDAR
          Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: TableCalendar(
              focusedDay: focusedDay,
              firstDay: DateTime(2020),
              lastDay: DateTime(2030),

              selectedDayPredicate: (day) => isSameDay(selectedDay, day),

              onDaySelected: (selected, focused) {
                setState(() {
                  selectedDay = selected;
                  focusedDay = focused;
                });
              },

              eventLoader: _getEventsForDay,

              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Colors.purple,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                markerDecoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          // 📋 POSTS DU JOUR
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: _getEventsForDay(
                selectedDay ?? focusedDay,
              ).map((post) => _postCard(post)).toList(),
            ),
          ),

          // 💡 TIP
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade100, Colors.blue.shade100],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Text(
              "💡 Pro Tip: Post between 14h-16h for max engagement",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 CARD POST
  Widget _postCard(Map<String, dynamic> post) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(child: Text(post["platform"][0])),
        title: Text(post["content"]),
        subtitle: Text("${post["platform"]} • ${post["time"]}"),
        trailing: Icon(Icons.more_vert),
      ),
    );
  }
}
