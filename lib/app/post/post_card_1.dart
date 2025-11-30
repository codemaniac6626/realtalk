import 'package:flutter/material.dart';

class PostCard1 extends StatefulWidget {
  String _text;
  getText() {
    return _text;
  }

  @override
  _PostCard1State createState() => _PostCard1State();
}

class _PostCard1State extends State<PostCard1> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (String value) {
        widget._text = value;
      },
      keyboardType: TextInputType.multiline,
      maxLines: null,
      decoration: InputDecoration(
          border: InputBorder.none, hintText: "What's on your mind?"),
    );
  }
}
