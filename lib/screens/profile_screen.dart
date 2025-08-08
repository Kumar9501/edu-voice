import 'package:flutter/material.dart';

import 'package:my_new_app/screens/my_profile_screen.dart';
import 'package:my_new_app/screens/change_password_screen.dart';
import 'package:my_new_app/screens/attendance_screen.dart';
import 'package:my_new_app/screens/login_page.dart';
import 'package:my_new_app/screens/my_courses_screen.dart';
import 'package:my_new_app/screens/fee_status_screen.dart';
import 'package:my_new_app/screens/help_support_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F8),
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2196F3), Color(0xFF21CBF3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ Avatar
            CircleAvatar(
              radius: 50,
              backgroundImage: const AssetImage(
                'assets/images/profile_placeholder.png',
              ),
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(height: 12),
            const Text(
              'Gaurav Kumar',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E88E5),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'B.Tech CSE, 3rd Year',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 2),
            const Text(
              'Roll No: GU-2023-3443',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),

            // ✅ Options
            _buildProfileOption(
              context,
              icon: Icons.edit,
              text: 'My Profile',
              destination: const MyProfileScreen(),
            ),
            _buildProfileOption(
              context,
              icon: Icons.lock,
              text: 'Change Password',
              destination: const ChangePasswordScreen(),
            ),
            _buildProfileOption(
              context,
              icon: Icons.check_circle_outline,
              text: 'View Attendance',
              destination: const AttendanceScreen(),
            ),
            _buildProfileOption(
              context,
              icon: Icons.book,
              text: 'My Courses',
              destination: const MyCoursesScreen(),
            ),
            _buildProfileOption(
              context,
              icon: Icons.payment,
              text: 'Fee Status',
              destination: const FeeStatusScreen(),
            ),
            _buildProfileOption(
              context,
              icon: Icons.help_outline,
              text: 'Help & Support',
              destination: const HelpSupportScreen(),
            ),

            const SizedBox(height: 24),

            // // ✅ AI Assistant
            // Container(
            //   padding: const EdgeInsets.all(16),
            //   decoration: BoxDecoration(
            //     gradient: const LinearGradient(
            //       colors: [Color(0xFFFFF9C4), Color(0xFFFFF176)],
            //       begin: Alignment.topLeft,
            //       end: Alignment.bottomRight,
            //     ),
            //     borderRadius: BorderRadius.circular(12),
            //     boxShadow: [
            //       BoxShadow(
            //         color: Colors.yellow.shade200.withOpacity(0.5),
            //         blurRadius: 6,
            //         offset: const Offset(0, 3),
            //       ),
            //     ],
            //   ),
            //   child: Row(
            //     children: const [
            //       Icon(Icons.smart_toy, color: Colors.black87),
            //       SizedBox(width: 8),
            //       Expanded(
            //         child: Text(
            //           'Ask AI about your profile!',
            //           style: TextStyle(fontSize: 16),
            //         ),
            //       ),
            //       Icon(Icons.arrow_forward_ios, size: 16),
            //     ],
            //   ),
            // ),

            // const SizedBox(height: 32),

            // ✅ Logout
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                backgroundColor: const Color(0xFF2196F3),
                foregroundColor: Colors.white,
                elevation: 5,
              ),
            ),

            const SizedBox(height: 12),
            const Text(
              'Version 1.0.0 | Privacy Policy',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    BuildContext context, {
    required IconData icon,
    required String text,
    required Widget destination,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(text, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => destination),
          );
        },
      ),
    );
  }
}
