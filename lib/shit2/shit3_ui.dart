import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teseer_grad_project/shit2/servies3.dart';

import 'authservices.dart'; // ملفك اللي فيه ApiServices

class GoogleLoginController1 extends GetxController {
  final AuthService _authService = AuthService();
  final ApiServices _apiService = ApiServices();

  var isLoading = false.obs;

  Future<void> signIn() async {
    try {
      isLoading.value = true;

      // تسجيل الدخول في Google عبر Firebase
      String? idToken = await _authService.signInWithGoogle();

      if (idToken != null) {
        print("🔑 ID Token: $idToken");

        // إرسال التوكن للباك اند
        await _apiService.loginToBackend(idToken);

        Get.snackbar(
          "نجاح",
          "تم تسجيل الدخول و ارسال التوكن للباك اند",
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          "فشل",
          "المستخدم لغى تسجيل الدخول",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        "خطأ",
        "حدث خطأ أثناء تسجيل الدخول: $e",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}

class GoogleLoginPage1 extends StatelessWidget {
  GoogleLoginPage1({super.key});

  final GoogleLoginController1 controller = Get.put(GoogleLoginController1());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تسجيل الدخول باستخدام Google")),
      body: Center(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const CircularProgressIndicator();
          }

          return ElevatedButton.icon(
            onPressed: controller.signIn,
            icon: const Icon(Icons.login),
            label: const Text("Sign in with Google"),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              textStyle: const TextStyle(fontSize: 16),
            ),
          );
        }),
      ),
    );
  }
}
