import 'package:firebase_auth/firebase_auth.dart';
export 'package:firebase_auth/firebase_auth.dart' hide FirebaseAuth;

class Auth {
  static User currentUser;

  static FirebaseAuth get instance {
    return FirebaseAuth.instance;
  }
}
