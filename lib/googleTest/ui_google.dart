import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../google_signin/services.dart';

class GoogleLoginUi extends StatelessWidget {
  GoogleLoginUi({super.key});

  final GoogleAuthService _googleAuth = Get.put(GoogleAuthService());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Google Login"),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () async {
            String? token = await _googleAuth.signInWithGoogle();
          // String? token= await _googleAuth.getGoogleIdTokenAndSendToApi();
            if (token != null) {
              Get.snackbar(
                "نجاح",
                "تم تسجيل الدخول بنجاح 🎉",
                snackPosition: SnackPosition.BOTTOM,
              );
            } else {
              Get.snackbar(
                "فشل",
                "لم يتم تسجيل الدخول!",
                snackPosition: SnackPosition.BOTTOM,
              );
            }
          },
          icon: const Icon(Icons.login),
          label: const Text("تسجيل الدخول باستخدام Google"),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
