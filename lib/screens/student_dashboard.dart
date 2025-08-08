import 'package:flutter/material.dart';
import 'lecture.dart';
import 'profile_screen.dart';
import 'notification_screen.dart';
import 'lecture_video_screen.dart';
import 'package:my_new_app/screens/ai_assistant_screen.dart'; // ✅ NEW AI Screen

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  final List<Lecture> allLectures = [
    Lecture(
      topic: 'Machine Learning Basics',
      subject: 'AI',
      teacher: 'Prof. Sharma',
      date: DateTime(2025, 7, 30),
    ),
    Lecture(
      topic: 'Data Structures',
      subject: 'Computer Science',
      teacher: 'Prof. Kaur',
      date: DateTime(2025, 7, 30),
    ),
    Lecture(
      topic: 'Nationalism in India',
      subject: 'Social Science',
      teacher: 'Mrs. Singh',
      date: DateTime(2025, 7, 30),
    ),
    Lecture(
      topic: 'Periodic Classification of Elements',
      subject: 'Science',
      teacher: 'Mr. Iyer',
      date: DateTime(2025, 7, 30),
    ),
    Lecture(
      topic: 'Letter to Editor',
      subject: 'Hindi',
      teacher: 'Mrs. Gupta',
      date: DateTime(2025, 7, 30),
    ),
  ];

  List<Lecture> filteredLectures = [];
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    _searchController.addListener(_filterLectures);

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
    _filterLectures();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _filterLectures() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredLectures = allLectures.where((lecture) {
        final matchQuery =
            lecture.topic.toLowerCase().contains(query) ||
            lecture.subject.toLowerCase().contains(query) ||
            lecture.teacher.toLowerCase().contains(query);
        final matchDate =
            lecture.date.year == _selectedDate.year &&
            lecture.date.month == _selectedDate.month &&
            lecture.date.day == _selectedDate.day;
        return matchQuery && matchDate;
      }).toList();
    });
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
      _filterLectures();
    }
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return now.year == date.year &&
        now.month == date.month &&
        now.day == date.day;
  }

  @override
  Widget build(BuildContext context) {
    String dateLabel = _isToday(_selectedDate)
        ? "Today's Lectures"
        : "Lectures on ${_selectedDate.toLocal().toString().split(' ')[0]}";

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFe0f7fa), Color(0xFF80deea)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ✅ HEADER ROW
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen(),
                          ),
                        );
                      },
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundImage: AssetImage(
                          'assets/images/profile_placeholder.png',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: const InputDecoration(
                          hintText: 'Search lectures...',
                          prefixIcon: Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.symmetric(vertical: 0),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications, color: Colors.teal),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotificationScreen(),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.calendar_today,
                        color: Colors.teal,
                      ),
                      onPressed: _pickDate,
                    ),
                  ],
                ),
              ),

              // ✅ LECTURE LIST HEADER
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    dateLabel,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ),
              ),

              // ✅ LECTURE LIST
              Expanded(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: ListView.builder(
                      itemCount: filteredLectures.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (_, index) {
                        final lecture = filteredLectures[index];
                        return Card(
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      LectureVideoScreen(lecture: lecture),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "📚 Topic: ${lecture.topic}",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text("📖 Subject: ${lecture.subject}"),
                                  const SizedBox(height: 4),
                                  Text("👨‍🏫 Teacher: ${lecture.teacher}"),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              const Divider(height: 1),

              // ✅ AI Assistant Icon Footer
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 5),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Need help? Ask AI!',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.smart_toy_outlined,
                          color: Colors.teal,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AIAssistantScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
