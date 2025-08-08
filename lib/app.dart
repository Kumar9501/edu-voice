import 'package:flutter/material.dart';
import 'package:my_new_app/screens/login_page.dart';
import 'package:my_new_app/screens/start_page.dart';
import 'package:my_new_app/screens/student_dashboard.dart';
import 'package:my_new_app/screens/teacher_dashboard.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My Flutter App",
      theme: ThemeData(primarySwatch: Colors.blue),

      initialRoute: '/',

      routes: {
        '/': (context) => StartPage(),
        '/login': (context) => LoginScreen(),
        '/tdashboard': (context) => TeacherDashboard(), // ✅ FIXED
        '/dashboard': (context) => StudentDashboard(),  // ✅ FIXED
      },
    );
  }
}
