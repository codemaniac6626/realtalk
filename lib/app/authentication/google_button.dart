import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class GoogleButton extends StatelessWidget {
  const GoogleButton({
    Key key,
    @required this.label,
    @required this.onPress,
  }) : super(key: key);

  final String label;
  final void Function() onPress;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints.tightFor(width: 300),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          primary: Colors.white,
          onPrimary: Colors.grey,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(60),
          ),
        ),
        onPressed: onPress,
        child: ListTile(
          leading: ConstrainedBox(
            constraints: BoxConstraints.tightFor(height: 30),
            child: Image.asset('assets/google.png'),
          ),
          title: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
