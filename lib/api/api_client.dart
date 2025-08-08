import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  static final FlutterSecureStorage secureStorage = FlutterSecureStorage();

  static Future<http.Response> postRequest(
    String url,
    Map<String, dynamic> body,
    String username,
  ) async {
    try {
      print("📤 POST Request: $url");
      print("📦 Body: $body");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "x-api-key": "reqres-free-v1",
        },
        body: jsonEncode(body),
      );

      print("✅ Response (${response.statusCode}): ${response.body}");
      return response;
    } catch (e) {
      print("❌ API Error: $e");
      rethrow;
    }
  }

  static Future<http.Response> getRequest(
    String url,
    Map map, {
    String? token,
  }) async {
    print("profile 2nd step--------------------");
    token ??= await secureStorage.read(key: 'login_token');
    print('🔐 Fetched Token: $token');
    try {
      print("📥 GET Request: $url");
      print("🔐 Using Token: $token");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          // "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      print("✅ Response (${response.statusCode}): ${response.body}");
      return response;
    } catch (e) {
      print("❌ GET API Error: $e");
      rethrow;
    }
  }
}
