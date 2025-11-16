import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../googleTest/signupservicees.dart';


class GoogleController1 extends GetxController {
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final ApiServices1 _api = ApiServices1();

  // دالة تسجيل الدخول
  Future<void> signInWithGoogle() async {
    try {
      // فتح شاشة اختيار الإيميل
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        print("❌ User cancelled");
        return;
      }

      print("📧 User Email: ${googleUser.email}");

      // الحصول على التوكين
      final GoogleSignInAuthentication auth =
      await googleUser.authentication;

      final idToken = auth.idToken;

      print("🔑 ID Token: $idToken");

      // إرسال التوكن للباك
      if (idToken != null) {
        await _api.sendIdToken(idToken);
      }
    } catch (e) {
      print("❌ Google login error: $e");
    }
  }
}
