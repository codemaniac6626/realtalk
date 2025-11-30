import 'package:flutter/material.dart';
import 'package:realtalk/app/authentication/auth_button.dart';
import 'package:realtalk/app/authentication/sign_in_page.dart';
import 'package:realtalk/app/authentication/sign_up_page.dart';

class Onboarding extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF3B3B45),
      body: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.4),
              BlendMode.dstATop,
            ),
            image: AssetImage(
              "assets/onboarding_background.jpg",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Hero(
                tag: 'app_logo',
                child: Image(
                  image: AssetImage(
                    'assets/RealTalk_Logo_small.png',
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                '''Express your feelings freely\n& have one-on-one\nconversations with peers\nthat care for you...''',
                textAlign: TextAlign.center,
                style: TextStyle(
                  height: 1.5,
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
              SizedBox(
                height: 50,
              ),
              Text(
                'March upon a new journey...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
              SizedBox(
                height: 40,
              ),
              ConstrainedBox(
                constraints: BoxConstraints.tightFor(
                  height: 40,
                  width: 120,
                ),
                child: AuthButton(
                  label: 'JOIN',
                  onPress: () {
                    Navigator.pushNamed(
                      context,
                      SignUp.id,
                    );
                  },
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    SignIn.id,
                  );
                },
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 18,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Already a member? ',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                      TextSpan(
                        text: 'Log in',
                        style: TextStyle(
                          color: Color(0xFFFF8484).withOpacity(0.5),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
