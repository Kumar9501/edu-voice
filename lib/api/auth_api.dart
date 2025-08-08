import 'dart:convert';
import 'api_client.dart';
import 'api_constants.dart';

class AuthApi {
  static Future<Map<String, dynamic>> loginUser(
    String email,
    String password,
    String username,
  ) async {
    final body = {"identifier": email, "password": password};

    final response = await ApiClient.postRequest(
      ApiConstants.login,
      body,
      username,
    );

    return {
      "statusCode": response.statusCode,
      "body": jsonDecode(response.body), // ✅ Parsed JSON
      "rawBody": response.body, // (optional) raw response string
    };
  }
}
