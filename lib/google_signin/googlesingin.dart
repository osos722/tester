import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Googlesingin extends StatelessWidget {
   Googlesingin({super.key});

  // تعريف GoogleSignIn
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  Future<void> _signInWithGoogle() async {
    try {
      // فتح شاشة اختيار حساب Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        print("❌ User cancelled the login");
        return;
      }

      // الحصول على ID Token و Access Token
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final String? idToken = googleAuth.idToken;
      final String? accessToken = googleAuth.accessToken;

      if (idToken == null || accessToken == null) {
        print("❌ Failed to get tokens from GoogleSignIn");
        return;
      }

      // عمل Credential لتسجيل الدخول في Firebase
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: accessToken,
      );

      UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);

      print("✅ User signed in: ${userCredential.user?.displayName}");
      print("ID Token: $idToken");
    } catch (e) {
      print("❌ Error signing in with Google: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: _signInWithGoogle, // لما تضغط الزر يعمل Google Sign-In
          child: const Text("Sign in with Google"),
        ),
      ),
    );
  }
}
