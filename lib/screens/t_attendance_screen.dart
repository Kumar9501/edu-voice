import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> attendanceData = [
      {'date': '2025-07-14', 'status': 'Present'},
      {'date': '2025-07-13', 'status': 'Present'},
      {'date': '2025-07-12', 'status': 'Absent'},
      {'date': '2025-07-11', 'status': 'Present'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        backgroundColor: const Color(0xFF00A8E8),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: attendanceData.length,
        itemBuilder: (context, index) {
          final record = attendanceData[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.calendar_today, color: Color(0xFF00A8E8)),
              title: Text(record['date']!),
              trailing: Chip(
                label: Text(
                  record['status']!,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: record['status'] == 'Present'
                    ? Colors.green
                    : Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}