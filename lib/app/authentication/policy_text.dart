import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PolicyText extends StatelessWidget {
  const PolicyText({
    Key key,
  }) : super(key: key);

  _launchURL() async {
    const url = 'https://flutter.dev';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'By creating an account you agree to our',
            style: TextStyle(color: Colors.grey),
          ),
          TextSpan(
            text: ' Terms of Sevice & Privacy Policy',
            style: TextStyle(color: Colors.blue),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                _launchURL();
              },
          ),
        ],
      ),
    );
  }
}
