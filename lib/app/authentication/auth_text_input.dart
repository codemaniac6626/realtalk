import 'package:flutter/material.dart';

var kInputDecoration = InputDecoration(
  hintStyle: TextStyle(
    color: Colors.white10,
  ),
  enabledBorder: UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.white, width: 2),
  ),
  focusedBorder: UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.white, width: 2),
  ),
  border: UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.white, width: 2),
  ),
);

class AuthTextInput extends StatelessWidget {
  final String hintText;
  final void Function(String) onChange;
  final bool obscureText;
  final TextInputType keyboardType;

  const AuthTextInput({
    Key key,
    this.hintText = '',
    @required this.onChange,
    @required this.obscureText,
    @required this.keyboardType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: TextStyle(color: Colors.white),
      decoration: kInputDecoration.copyWith(hintText: hintText),
      onChanged: onChange,
    );
  }
}
