import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:my_new_app/api/auth_api.dart';
// Make sure you import your actual AuthApi:

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();

  final FlutterSecureStorage secureStorage = FlutterSecureStorage();

  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _fadeIn = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  //  Future<void> handleLogin(
  //   String email,
  //   String password,
  //   String username,
  //   BuildContext context,
  // ) async {
  //   if (email.isEmpty || password.isEmpty || username.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("❌ All fields are required")),
  //     );
  //     return;
  //   }

  //   try {
  //     final response = await AuthApi.loginUser(email, password, username);

  //     print("Status Code: ${response['statusCode']}");
  //     print("Role=====>>>>>: ${response['role']}");

  //     if (response['statusCode'] == 200) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("✅ Login Success: ${response['token']}")),
  //       );

  //       if (response['role'] == 'teacher') {
  //         Navigator.pushNamed(context, "/tdashboard");
  //       } else {
  //         Navigator.pushNamed(context, "/dashboard");
  //       }
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("❌ ${response['body']['error']}")),
  //       );
  //     }
  //   } catch (e) {
  //     print("❌ Login Error: $e");
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(const SnackBar(content: Text("❌ Login Failed")));
  //   }
  // }

  Future<void> handleLogin(
    String email,
    String password,
    String username,
    BuildContext context,
  ) async {
    if (email.isEmpty || password.isEmpty || username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ All fields are required")),
      );
      return;
    }
    try {
      final response = await AuthApi.loginUser(
        // data sent to the API
        emailController.text.trim(),
        passwordController.text.trim(),
        usernameController.text.trim(),
      );

      print(
        "Status Code: ${response['statusCode']}",
      ); //this is the reposne after successfull login with status code
      print(
        "Full Response Body: ${response['body']}",
      ); // this is fully response get from the API there is show role token authentication and all.

      // ✅ Extract token from response['body']
      final token =
          response['body']['token']; //save the token in to the variable from the API
      final role = response['body']['role']; //save role from the API response

      if (response['statusCode'] == 200) {// this is the main condition where to check when status code == 200 getting from the backend then we will excuted all the navigation to the required routes.
        await secureStorage.write(key: 'login_token', value: token);
        await secureStorage.write(key: 'user_role', value: role);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("✅ Login Success: ${response['body']['token']}"),
          ),
        );

        if (response['body']['role'] == 'teacher') {
          //here implemented the functionality navigate according to getting role base from the API after login
          Navigator.pushNamed(
            context,
            "/tdashboard",
          ); //this is teacher dashboard
        } else {
          Navigator.pushNamed(
            context,
            "/dashboard",
          ); // this is student dashboard
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("❌ ${response['body']['error']}"),
          ), //here is throw the erro when you hit the API or send wrong data or all things cover in it
        );
      }
    } catch (e) {
      // throw the exception error when try internal function not working.
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Login Failed")));
    }
  }

  // void _navigateWithSlide(Widget nextPage) {
  //   Navigator.pushReplacement(
  //     context,
  //     PageRouteBuilder(
  //       transitionDuration: const Duration(milliseconds: 600),
  //       pageBuilder: (context, animation, secondaryAnimation) => nextPage,
  //       transitionsBuilder: (context, animation, secondaryAnimation, child) {
  //         const begin = Offset(1.0, 0.0);
  //         const end = Offset.zero;
  //         const curve = Curves.easeInOut;

  //         final tween = Tween(
  //           begin: begin,
  //           end: end,
  //         ).chain(CurveTween(curve: curve));
  //         final offsetAnimation = animation.drive(tween);

  //         return SlideTransition(position: offsetAnimation, child: child);
  //       },
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 170, 143, 135),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeIn,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('assets/images/logo.png', width: 50, height: 50),
                const SizedBox(height: 8),
                const Text(
                  'EduVoice',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Nice to see You',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Enter your details to Log into your account',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 32),

                /// Email
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: 'email@domain.com',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                /// Password
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                /// Username
                TextField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    hintText: 'Username',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 24),
                // SizedBox(
                //   width: double.infinity,
                //   child: ElevatedButton(
                //     onPressed: () {
                //       handleLogin(
                //        email,
                //         context,
                //       );
                //     },
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      String email = emailController.text.trim();
                      String password = passwordController.text.trim();
                      String username = usernameController.text.trim();

                      if (email.isEmpty ||
                          password.isEmpty ||
                          username.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("⚠ Please enter email & password"),
                          ),
                        );
                      } else {
                        handleLogin(
                          email,
                          password,
                          username,
                          context,
                        ); // ✅ API Call
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: const [
                    Expanded(child: Divider(color: Colors.black)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text('or'),
                    ),
                    Expanded(child: Divider(color: Colors.black)),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.g_mobiledata, size: 24),
                    label: const Text('Continue with Google'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'By clicking continue, you agree to our Terms of Service and Privacy Policy',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
