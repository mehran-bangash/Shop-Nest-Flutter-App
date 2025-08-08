import 'package:firebase_auth/firebase_auth.dart';
import 'package:shop_nest/core/utils/utils.dart';

class AuthServices {
  AuthServices._();
  static final AuthServices authServices = AuthServices._();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> register(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      Utils.toastMessage(e.toString());
      return null;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return true;
    } catch (e) {
      Utils.toastMessage(e.toString());
      return false;
    }
  }

  Future<bool> forgotPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return true;
    } catch (e) {
      Utils.toastMessage(e.toString());
      return false;
    }
  }


  String? get currentUserId {
    return _auth.currentUser?.uid;
  }
}
