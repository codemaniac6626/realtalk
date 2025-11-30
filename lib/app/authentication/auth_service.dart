import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:realtalk/auth.dart';

class AuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Stream<User> get onUserChanges => Auth.instance.userChanges();

  Future<UserCredential> signInWithGoogle() async {
    final GoogleSignInAccount googleUser = await _googleSignIn.signIn();

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    UserCredential credentials =
        await Auth.instance.signInWithCredential(credential);
    Auth.currentUser = credentials.user;
    return credentials;
  }

  Future<UserCredential> registerWithEmail({
    @required String email,
    @required String password,
  }) async {
    UserCredential userCredential;
    try {
      userCredential = await Auth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      Auth.currentUser = userCredential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        Fluttertoast.showToast(
          msg: 'User already registered',
          toastLength: Toast.LENGTH_LONG,
        );
      } else if (e.code == 'invalid-email') {
        Fluttertoast.showToast(
          msg: 'Invalid Email',
          toastLength: Toast.LENGTH_LONG,
        );
      } else if (e.code == 'weak-password') {
        Fluttertoast.showToast(
          msg: 'Weak password',
          toastLength: Toast.LENGTH_LONG,
        );
      }
    }
    return userCredential;
  }

  Future<UserCredential> signInWithEmail({
    @required String email,
    @required String password,
  }) async {
    UserCredential userCredential;
    try {
      UserCredential userCredential =
          await Auth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Auth.currentUser = userCredential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Fluttertoast.showToast(
          msg: 'User not found for that email.',
          toastLength: Toast.LENGTH_LONG,
        );
      } else if (e.code == 'wrong-password' || e.code == 'invalid-email') {
        Fluttertoast.showToast(
          msg: 'Invalid credentials.',
          toastLength: Toast.LENGTH_LONG,
        );
      } else if (e.code == 'user-disabled') {
        Fluttertoast.showToast(
          msg: 'User disabled',
          toastLength: Toast.LENGTH_LONG,
        );
      }
    }
    return userCredential;
  }

  Future signOut() async {
    await Auth.instance.signOut();
  }
}
