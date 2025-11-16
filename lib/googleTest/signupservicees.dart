import 'package:dio/dio.dart';

class ApiServices1 {
  final Dio _dio = Dio();

  Future<Response?> sendIdToken(String idToken) async {
    try {
      final response = await _dio.post(
        "https://69s0gmql-7210.uks1.devtunnels.ms/api/Google/login",
        data: {
          "idToken": idToken,
          //  "idToken": "string"
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );

      print("✅ Token sent successfully");
     // print("Response: ${response.data}");

      return response;
    } catch (e) {
      print("❌ Error sending token: $e");
      return null;
    }
  }
}
