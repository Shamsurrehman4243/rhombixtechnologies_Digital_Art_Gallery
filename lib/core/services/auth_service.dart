import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'user_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserCredential> signInWithGoogle() async {
    final GoogleSignIn google = GoogleSignIn.instance;

    await google.initialize();

    final account = await google.authenticate();

    final auth = account.authentication;

    final credential = GoogleAuthProvider.credential(idToken: auth.idToken);

    return await _auth.signInWithCredential(credential);
  }

  Future<UserCredential> signup(String email, String password) async {
    try {
      final user = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await user.user?.sendEmailVerification();

      await UserService().createUser(uid: user.user!.uid, email: email);

      return user;
    } on FirebaseAuthException catch (e) {
      if (e.code == "email-already-in-use") {
        throw FirebaseAuthException(
          code: "email-already-in-use",
          message: "Account already exists",
        );
      }

      rethrow;
    }
  }

  Future<UserCredential> login(String email, String password) async {
    final user = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    await user.user?.reload();

    final current = FirebaseAuth.instance.currentUser;

    if (current != null && !current.emailVerified) {
      await logout();

      throw FirebaseAuthException(
        code: "email-not-verified",
        message: "Verify email first",
      );
    }

    return user;
  }

  Future<void> resendVerification() async {
    final user = _auth.currentUser;

    if (user != null) {
      await user.sendEmailVerification();
    }
  }

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
