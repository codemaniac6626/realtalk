import 'package:flutter/material.dart';
import 'package:realtalk/app/authentication/avatar_picker_list.dart';

var kTextStyle = TextStyle(
  color: Colors.white,
  fontSize: 15,
  fontWeight: FontWeight.bold,
);
var kInputDecoration = InputDecoration(
  fillColor: Colors.white,
  hintText: 'Enter here',
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.white,
    ),
    borderRadius: BorderRadius.circular(10),
  ),
  hintStyle: TextStyle(
    color: Colors.white10,
  ),
);

class Page1 extends StatelessWidget {
  final String userAvatarUrl;
  final Function(String) onPickAvatar;
  final Function(String) onChangeUserName;
  final Function(String) onChangeBio;

  const Page1({
    Key key,
    @required this.userAvatarUrl,
    @required this.onPickAvatar,
    @required this.onChangeUserName,
    @required this.onChangeBio,
  }) : super(key: key);

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        child: ListView(
          children: [
            SizedBox(
              height: 40,
            ),
            Text(
              'Hey, Glad to have you! Please fill in the details to continue.',
              style: kTextStyle.copyWith(fontSize: 20),
              overflow: TextOverflow.fade,
              softWrap: true,
            ),
            SizedBox(
              height: 35,
            ),
            Text(
              'Which avatar best represents you?',
              style: kTextStyle,
            ),
            Container(
              height: 100,
              child: AvatarPickerList(
                pickedAvatarUrl: userAvatarUrl,
                onPick: onPickAvatar,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "What's your name?",
              style: kTextStyle,
            ),
            SizedBox(
              height: 15,
            ),
            TextField(
              style: TextStyle(color: Colors.white),
              cursorColor: Colors.white,
              decoration: kInputDecoration,
              onChanged: (value) {
                onChangeUserName(value);
              },
            ),
            SizedBox(
              height: 45,
            ),
            Text(
              'Tell your peers more about yourself',
              style: kTextStyle,
            ),
            SizedBox(
              height: 15,
            ),
            TextField(
              maxLines: 10,
              cursorColor: Colors.white,
              style: TextStyle(color: Colors.white),
              decoration: kInputDecoration,
              onChanged: (value) {
                onChangeBio(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
