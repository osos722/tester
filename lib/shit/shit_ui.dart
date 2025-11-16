import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teseer_grad_project/shit/shit_controller.dart';


class GoogleLoginPage extends StatelessWidget {
  GoogleLoginPage({super.key});

  final GoogleController1 controller = Get.put(GoogleController1());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Google Login")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            controller.signInWithGoogle();
          },
          child: const Text("Sign in with Google"),
        ),
      ),
    );
  }
}
