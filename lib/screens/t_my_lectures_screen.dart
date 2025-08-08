import 'package:flutter/material.dart';

class MyLecturesScreen extends StatelessWidget {
  const MyLecturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> lectures = [
      {'title': 'Sorting Algorithms', 'date': '2025-07-10'},
      {'title': 'Process Synchronization', 'date': '2025-07-11'},
      {'title': 'Normalization in DBMS', 'date': '2025-07-12'},
      {'title': 'Regression Models', 'date': '2025-07-13'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Lectures'),
        backgroundColor: const Color(0xFF00A8E8),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lectures.length,
        itemBuilder: (context, index) {
          final lecture = lectures[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.video_library, color: Color(0xFF00A8E8)),
              title: Text(lecture['title']!,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Uploaded on: ${lecture['date']}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // TODO: Open lecture details or video screen
              },
            ),
          );
        },
      ),
    );
  }
}
