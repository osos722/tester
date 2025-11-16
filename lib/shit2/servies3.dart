import 'package:dio/dio.dart';
import 'dart:convert';

class ApiServices {
  final Dio _dio = Dio();

  Future<void> loginToBackend(String idToken) async {
    try {
      final response = await _dio.post(
        "https://69s0gmql-7210.uks1.devtunnels.ms/api/Google/login",
        data:jsonEncode({
          "idToken": idToken,
          //idToken// لو السيرفر متوقع IdToken غيرها
        }),
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        String jwt = data["token"];
        bool isNewUser = data["isNewUser"];
        print("✅ JWT: $jwt");
        print("✅ Is New User: $isNewUser");
        // خزن الـ JWT في SharedPreferences أو أي طريقة تخزين
      } else {
        print("❌ Failed to login: ${response.data}");
      }
    } catch (e) {
      print("❌ Error sending token: $e");
    }
  }
}
