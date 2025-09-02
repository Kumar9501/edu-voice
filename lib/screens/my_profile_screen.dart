import 'package:flutter/material.dart';
import 'package:my_new_app/api/api_profile.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  Map<String, dynamic> data = {};

  @override
  void initState() {
    super.initState();
    getProfileData(); // ✅ Call API when screen opens
  }

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const Divider(),
        ],
      ),
    );
  }

  Future<void> getProfileData() async {
    try {
      final response = await AuthApi.getProfile();
      // print("$response This is my Profile response====>>>>>>>>>>>>.");

      if (response['statusCode'] == 200) {
        setState(() {
          data = response['body']; // Store map data
        });

        // ✅ Print all keys and values
        // data.forEach((key, value) {
        //   print("$key : $value");
        // });

        // // ✅ Example: Print specific values
        // print("Name: ${data['name']}");
        // print("Email: ${data['email']}");
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      print("❌ Profile Fetch Error: $e");
    }
  }

  void _onEditPressed(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Edit Profile tapped!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00BCD4), Color(0xFF009688)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildInfoRow('Student Name', data['name']),
            buildInfoRow('Student ID', data['studentGuid']),
            // buildInfoRow('Admission ID', 'SEDAE4706'),
            // Row(
            //   children: [
            //     Expanded(child: buildInfoRow('Gender', 'Male')),
            //     Expanded(child: buildInfoRow('Date of Birth', '30/10/2004')),
            //   ],
            // ),
            buildInfoRow('Email ID', data['email']),
            buildInfoRow('Mobile Number', data['contactNumber']),
            // buildInfoRow(
            //   'Address',
            //   'VILLAGE CHAK GUJRAN POST OFFICE PIPLANWALA, '
            //       'TEHSIL AND DISTRICT : HOSHIARPUR, PUNJAB, 146001, '
            //       'Hoshiarpur, 146001, INDIA',
            // ),
            buildInfoRow('Role', data['role']),
            buildInfoRow('Father Name', data['fatherName']),
            buildInfoRow('Mother Name', data['motherName']),
            // const Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            //   child: Text(
            //     'Std id: GU-2023-3443',
            //     style: TextStyle(fontSize: 12, color: Colors.black54),
            //   ),
            // ),
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () => _onEditPressed(context),
      //   icon: const Icon(Icons.edit),
      //   label: const Text('Edit'),
      //   backgroundColor: Colors.teal,
      //   elevation: 6,
      // ),
    );
  }
}
