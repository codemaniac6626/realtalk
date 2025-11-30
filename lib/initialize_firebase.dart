import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/foundation.dart';
// import 'package:realtalk/auth.dart';
// import 'package:realtalk/store.dart';

Future<void> initializeFirebase() async {
  await Firebase.initializeApp();

  // TODO Disable following lines to use production instances
  // Use Firebase local emulators to test the app

  // String host = defaultTargetPlatform == TargetPlatform.android
  //     ? '10.0.2.2'
  //     : 'localhost';

  // Auth.instance.useEmulator('http://$host:9099');
  // Store.instance.settings = Settings(
  //   host: '$host:8080',
  //   sslEnabled: false,
  //   persistenceEnabled: false,
  // );
}
