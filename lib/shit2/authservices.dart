import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// تسجيل الدخول باستخدام Google
  Future<String?> signInWithGoogle() async {
    try {
      await _googleSignIn.disconnect();
      await _googleSignIn.signOut();
      // فتح شاشة اختيار الحساب
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; // المستخدم لغى العملية

      // الحصول على credentials من Firebase
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken, // ده اللي هنبعته للـ backend
      );

      // تسجيل الدخول في Firebase
      UserCredential userCredential = await _auth.signInWithCredential(credential);
      final firebaseIdToken =
      await userCredential.user!.getIdToken(true);
      // ارجع الـ ID token
      print('tokennnnnnnn : ${firebaseIdToken}');
    //  print("${firebaseIdToken?.length}");
      return firebaseIdToken;
     // return googleAuth.idToken;
    } catch (e) {
      print("Error signing in with Google: $e");
      return null;
    }
  }
}