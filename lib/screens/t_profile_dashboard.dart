import 'package:flutter/material.dart';

// ✅ Import your screens
import 'package:my_new_app/screens/my_profile_screen.dart';
import 't_change_password_screen.dart';
import 't_attendance_screen.dart';
import 't_my_lectures_screen.dart';
import 't_my_courses_screen.dart';
import 't_help_support_screen.dart';
import 'package:my_new_app/screens/login_page.dart'; // ✅ Import your Login screen

class TeacherProfileScreen extends StatelessWidget {
  const TeacherProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0,
        backgroundColor: const Color(0xFF00A8E8),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/images/t_placeholder.png'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Mr. John Doe',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0077B6),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Mathematics Teacher\nID: TCH-2023-1234',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                _buildTile(context, Icons.person, 'My Profile', const MyProfileScreen()),
                _buildTile(context, Icons.lock, 'Change Password', const ChangePasswordScreen()),
                _buildTile(context, Icons.assignment, 'Attendance', const AttendanceScreen()),
                _buildTile(context, Icons.video_library, 'My Lectures', const MyLecturesScreen()),
                _buildTile(context, Icons.school, 'My Courses', const MyCoursesScreen()),
                _buildTile(context, Icons.help_outline, 'Help & Support', const HelpSupportScreen()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // ✅ LOGOUT: Navigate to Login & remove all previous routes
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A8E8),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ),
          const Text(
            'Version 1.0.0 | Privacy Policy',
            style: TextStyle(
              fontSize: 12,
              color: Colors.black45,
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildTile(BuildContext context, IconData icon, String label, Widget screen) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF00A8E8)),
        title: Text(label),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => screen),
          );
        },
      ),
    );
  }
}
