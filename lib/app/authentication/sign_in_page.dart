import 'package:flutter/material.dart';
import 'package:realtalk/app/authentication/auth_button.dart';
import 'package:realtalk/app/authentication/auth_service.dart';
import 'package:realtalk/app/authentication/auth_text_input.dart';
import 'package:realtalk/app/authentication/google_button.dart';
import 'package:realtalk/app/authentication/sign_up_page.dart';
import 'package:realtalk/main.dart';

class SignIn extends StatefulWidget {
  static String id = 'signIn';

  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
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
              label: 'Sign In',
              onPress: () async {
                var userCredential = await _authService.signInWithEmail(
                  email: email,
                  password: password,
                );
                if (userCredential != null) {
                  Navigator.pushReplacementNamed(
                    context,
                    RootController.id,
                  );
                }
              },
            ),
            Hero(
              tag: 'google_button',
              child: GoogleButton(
                label: 'Login with Google',
                onPress: () async {
                  var credentials = await _authService.signInWithGoogle();
                  if (credentials != null) {
                    Navigator.pushReplacementNamed(
                      context,
                      RootController.id,
                    );
                  }
                },
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(
                  context,
                  SignUp.id,
                );
              },
              child: Text(
                'Sign Up',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
