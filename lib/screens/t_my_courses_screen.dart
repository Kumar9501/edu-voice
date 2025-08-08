import 'package:flutter/material.dart';

class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> courses = [
      {'title': 'Data Structures', 'code': 'CS101'},
      {'title': 'Operating Systems', 'code': 'CS203'},
      {'title': 'Database Management', 'code': 'CS305'},
      {'title': 'Machine Learning', 'code': 'AI401'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Courses'),
        backgroundColor: const Color(0xFF00A8E8),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.book, color: Color(0xFF00A8E8)),
              title: Text(course['title']!,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Course Code: ${course['code']}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // TODO: Open course details screen if needed
              },
            ),
          );
        },
      ),
    );
  }
}
