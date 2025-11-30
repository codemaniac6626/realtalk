import 'package:flutter/material.dart';
import 'package:realtalk/app/authentication/auth_button.dart';
import 'package:realtalk/app/authentication/auth_text_input.dart';
import 'package:realtalk/app/authentication/google_button.dart';
import 'package:realtalk/app/authentication/policy_text.dart';
import 'package:realtalk/app/authentication/sign_in_page.dart';
import 'package:realtalk/app/authentication/user_profile_input.dart';
import 'auth_service.dart';

class SignUp extends StatefulWidget {
  static String id = 'SignUp';

  @override
  _SignUpState createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final AuthService _authService = AuthService();

  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'app_logo',
              child: Image(
                image: AssetImage(
                  'assets/RealTalk_Logo_small.png',
                ),
                height: 120,
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints.tightFor(width: 300),
              child: Column(
                children: [
                  AuthTextInput(
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'email',
                    obscureText: false,
                    onChange: (value) {
                      setState(
                        () {
                          email = value;
                        },
                      );
                    },
                  ),
                  AuthTextInput(
                    keyboardType: TextInputType.text,
                    hintText: 'password',
                    obscureText: true,
                    onChange: (value) {
                      setState(
                        () {
                          password = value;
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            AuthButton(
              label: 'Sign Up',
              onPress: () async {
                var credentials = await _authService.registerWithEmail(
                  email: email,
                  password: password,
                );
                if (credentials != null) {
                  Navigator.pushReplacementNamed(
                    context,
                    UserProfileInput.id,
                  );
                }
              },
            ),
            Hero(
              tag: 'google_button',
              child: GoogleButton(
                onPress: () async {
                  var credentials = await _authService.signInWithGoogle();

                  if (credentials != null) {
                    Navigator.pushReplacementNamed(
                      context,
                      UserProfileInput.id,
                    );
                  }
                },
                label: 'Sign Up with Google',
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(
                  context,
                  SignIn.id,
                );
              },
              child: Text(
                'Already a user? Login',
              ),
            ),
            PolicyText(),
          ],
        ),
      ),
    );
  }
}
