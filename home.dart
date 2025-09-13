import 'package:flutter/material.dart';
import 'add_task.dart'; // ✅ Import AddTaskPage
import 'dead.dart';
import 'event.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // Sample data
  final List<Map<String, String>> todayTasks = const [
    {"title": "DBMS Assignment 3", "time": "11:59 PM"},
    {"title": "Prepare AI Seminar Slides", "time": "All Day"},
  ];

  final List<Map<String, String>> upcomingTasks = const [
    {"title": "Physics Lab Record Submission", "date": "Sept 25"},
    {"title": "Maths Internal Test 2", "date": "Sept 28, 10 AM"},
    {"title": "Mini Project Report Draft", "date": "Oct 2"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0f1724), // Dark background
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: const Color(0xFF1f3a6e),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {
              // Open calendar page or show calendar widget
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today’s Overview
            const Text(
              "Today’s Overview",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            ...todayTasks.map(
              (task) => Card(
                color: Colors.white.withOpacity(0.05),
                child: ListTile(
                  title: Text(
                    task["title"]!,
                    style: const TextStyle(color: Colors.white),
                  ),
                  trailing: Text(
                    task["time"]!,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  leading: const Icon(Icons.task, color: Colors.blueAccent),
                ),
              ),
            ),

            const SizedBox(height: 24),
            // Upcoming This Week
            const Text(
              "Upcoming This Week",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            ...upcomingTasks.map(
              (task) => Card(
                color: Colors.white.withOpacity(0.05),
                child: ListTile(
                  title: Text(
                    task["title"]!,
                    style: const TextStyle(color: Colors.white),
                  ),
                  trailing: Text(
                    task["date"]!,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  leading: const Icon(Icons.event, color: Colors.greenAccent),
                ),
              ),
            ),

            const SizedBox(height: 24),
            // Buttons to add tasks
            const Text(
              "Add New",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to AddTaskPage
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddTaskPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.task_alt),
                  label: const Text("Task"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddDeadlinePage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.assignment),
                  label: const Text("Deadline"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddEventPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.event),
                  label: const Text("Event"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
