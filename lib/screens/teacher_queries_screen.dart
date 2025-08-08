import 'package:flutter/material.dart';

class TeacherQueriesScreen extends StatelessWidget {
  const TeacherQueriesScreen({super.key});

  final List<Map<String, String>> queries = const [
    {
      'video': 'Triangles Basics',
      'date': '2025-07-22',
      'student': 'John Doe',
      'question': 'Can you explain theorem 1 again?'
    },
    {
      'video': 'Algebra Intro',
      'date': '2025-07-22',
      'student': 'Jane Smith',
      'question': 'Is there any practice PDF?'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Queries'),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: queries.length,
        itemBuilder: (context, index) {
          final query = queries[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(query['video'] ?? '',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.teal)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Date: ${query['date']}'),
                  Text('Student: ${query['student']}'),
                  const SizedBox(height: 4),
                  Text('Q: ${query['question']}'),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // TODO: Maybe open detail or reply screen
              },
            ),
          );
        },
      ),
    );
  }
}


