import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:get/get.dart';

class GoogleAuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Rx<User?> firebaseUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    firebaseUser.bindStream(_auth.authStateChanges());
  }

  /// تسجيل الدخول باستخدام Google
  Future<String?> signInWithGoogle() async {
    try {
      // فتح شاشة اختيار الحساب
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        print("❌ User cancelled the login");
        return null;
      }

      // الحصول على credentials
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // تسجيل الدخول في Firebase
      UserCredential userCredential = await _auth.signInWithCredential(credential);
      firebaseUser.value = userCredential.user;

      print("✅ User signed in: ${userCredential.user?.displayName}");
      print("ID Token: ${googleAuth.idToken}");

      // ارجع الـ ID token عشان تبعته للـ backend
      return googleAuth.idToken;
    } catch (e) {
      print("❌ Error signing in with Google: $e");
      return null;
    }
  }

  /// تسجيل الخروج
  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
    firebaseUser.value = null;
    print("✅ User signed out");
  }
}
