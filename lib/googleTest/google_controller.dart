import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'signupservicees.dart';

class GoogleAuthService extends GetxService {
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final ApiServices1 _apiServices = ApiServices1();

  /// تسجيل دخول Google فقط لجلب idToken ثم إرساله للباك إند
  Future<void> getGoogleIdTokenAndSendToApi() async {
    try {
      // فتح جوجل
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        print("❌ User cancelled Google login");
        return;
      }

      // الحصول على التوكين
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final idToken = googleAuth.idToken;

      print("🔵 Google Account: ${googleUser.email}");
      print("🟢 ID Token: $idToken");

      // إرسال التوكن للباك إند
      if (idToken != null) {
        await _apiServices.sendIdToken(idToken);
      }
    } catch (e) {
      print("❌ Error signing in with Google: $e");
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    print("🔴 Google signed out");
  }
}
