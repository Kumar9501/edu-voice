import 'dart:convert';
import 'api_client.dart';
import 'api_constants.dart';

class AuthApi {
  static Future<Map<String, dynamic>> getProfile() async {
    print('in profile api-----------------------');
    try {
      final response = await ApiClient.getRequest(
        ApiConstants.profile,
        {}, // ✅ Empty body for post request
      );

      return {
        "statusCode": response.statusCode,
        "body": jsonDecode(response.body), // ✅ Parsed JSON
        "rawBody": response.body, // Optional: Raw string
      };
    } catch (e) {
      return {
        "statusCode": 500,
        "body": {"error": "Failed to get profile", "details": e.toString()},
      };
    }
  }

  static Future<Map<String, dynamic>> getVideosData() async {
    print('in profile api-----------------------');
    try {
      final response = await ApiClient.getRequest(
        ApiConstants.getvideos,
        {}, // ✅ Empty body for post request
      );

      return {
        "statusCode": response.statusCode,
        "body": jsonDecode(response.body), // ✅ Parsed JSON
        "rawBody": response.body, // Optional: Raw string
      };
    } catch (e) {
      return {
        "statusCode": 500,
        "body": {"error": "Failed to get profile", "details": e.toString()},
      };
    }
  }
}
