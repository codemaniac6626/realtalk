import 'package:flutter/material.dart';
import 'package:realtalk/app/app.dart';
import 'package:realtalk/app/authentication/auth_service.dart';
import 'package:realtalk/app/authentication/onboarding.dart';
import 'package:realtalk/app/authentication/sign_in_page.dart';
import 'package:realtalk/app/authentication/sign_up_page.dart';
import 'package:realtalk/app/authentication/user_profile_input.dart';
import 'package:realtalk/app/global_variables.dart';
import 'package:realtalk/app/messages/messages.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/initialize_firebase.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFirebase();

  runApp(
    RealTalk(),
  );
}

class RealTalk extends StatefulWidget {
  @override
  _RealTalkState createState() => _RealTalkState();
}

class _RealTalkState extends State<RealTalk> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: themeDefault,
      title: 'RealTalk',
      debugShowCheckedModeBanner: false,
      initialRoute: RootController.id,
      routes: {
        RootController.id: (context) => RootController(),
        SignUp.id: (context) => SignUp(),
        SignIn.id: (context) => SignIn(),
        App.id: (context) => App(),
        Messages.id: (context) => Messages(),
        UserProfileInput.id: (context) => UserProfileInput(),
      },
    );
  }
}

class RootController extends StatefulWidget {
  static String id = 'rootController';

  const RootController({Key key}) : super(key: key);

  @override
  _RootControllerState createState() => _RootControllerState();
}

class _RootControllerState extends State<RootController> {
  @override
  Widget build(BuildContext context) {
    final AuthService auth = AuthService();

    return StreamBuilder(
      stream: auth.onUserChanges,
      builder: (context, AsyncSnapshot<User> snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          Auth.currentUser = snapshot.data;
          final bool signedIn = snapshot.hasData;
          return signedIn ? App() : Onboarding();
        }
        return Container(
          color: Colors.black,
        );
      },
    );
  }
}
