import 'package:flutter/material.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/store.dart';

class CommentPost extends StatelessWidget {
  final avatarImageURL; //= 'https://www.gstatic.com/stadia/gamers/avatars/xxhdpi/avatar_53.png';
  final userName; // = 'UserName';
  final postContent; // = 'Life is so boring these days. I feel stressed! people are utilising their time, I’m sitting here, binge-watching';
  final postTime; // = {'time': '32', 'unit': 'min'};
  final postColor;
  final String postEmail;
  String _comment;

  CommentPost(
      {Key key,
      @required this.postEmail,
      @required this.avatarImageURL,
      @required this.postContent,
      @required this.postTime,
      @required this.userName,
      @required this.postColor})
      : super(key: key);

  Container avatarPost() {
    return Container(
      // padding: EdgeInsets.all(5),
      child: Align(
        alignment: Alignment.topLeft,
        child: CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage(avatarImageURL),
        ),
      ),
    );
  }

  Container userNamePost() {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 5, 0, 5),
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          userName,
          style: TextStyle(
            fontSize: 20,
            color: Color(0xFF5A5A5A),
          ),
        ),
      ),
    );
  }

  Container contentPost() {
    return Container(
      child: Text(
        postContent,
        textAlign: TextAlign.start,
        style: TextStyle(
          color: Color(0xFF5A5A5A),
        ),
      ),
    );
  }

  convertDateTimeToPostTime(Duration timeDiff) {
    int days = timeDiff.inDays;
    if (days >= 365) // if one year or more
      return [(days / 365).toString(), 'year'];
    else if (days == 0) {
      int hrs = timeDiff.inHours;
      if (hrs == 1) // if 1 hour ago
        return ['1', 'hr'];
      else if (hrs == 0) {
        int minutes = timeDiff.inMinutes;
        if (minutes <= 1) // if less than 1 minute
          return ['few', 'secs'];
        else
          return [minutes, 'mins'];
      } else
        return [hrs, 'hrs'];
    } else {
      if (days == 1)
        return ['1', 'day']; //if 1 day ago
      else
        return [days, 'days'];
    }
  }

  Container timePost() {
    DateTime dateTimeNow = DateTime.now();
    var timeDiff = dateTimeNow.difference(postTime.toDate());
    var timeAgo = convertDateTimeToPostTime(timeDiff);
    return Container(
      child: Text(
        '${timeAgo[0].toString()} ${timeAgo[1].toString()} ago',
        style: TextStyle(
          color: Color(0xFF757575),
          fontSize: 15.0,
        ),
      ),
    );
  }

  Container textBox() {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: Colors.white,
      ),
      child: TextField(
        onChanged: (String value) {
          _comment = value;
        },
        keyboardType: TextInputType.multiline,
        minLines: 10,
        maxLines: 10,
        decoration: InputDecoration(
            border: InputBorder.none, hintText: "What's on your mind?"),
      ),
    );
  }

  Container cancelButton(BuildContext context) {
    return Container(
      child: TextButton(
        // color: Colors.transparent,
        // elevation: 0,
        onPressed: () {
          Navigator.pop(context);
        },
        child: Text(
          'Cancel',
          style: TextStyle(
            fontSize: 15,
            color: Color(0xff5a5a5a),
          ),
        ),
      ),
    );
  }

  void adder(String id) async {
    await Store.instance
        .collection('chatrooms')
        .doc(id)
        .collection('chats')
        .add({
      'to': postEmail.toString(),
      'from': Auth.currentUser.email,
      'message': _comment,
      'timestamp': DateTime.now(),
    });
  }

  Container sendButton() {
    String id;
    User currentUser = Auth.currentUser;
    return Container(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          primary: Color(0xffed8282),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: () {
          if (currentUser.email.toString().compareTo(postEmail) > 0) {
            id = currentUser.email.toString() + postEmail;
          } else {
            id = postEmail + currentUser.email.toString();
          }
          adder(id);
        },
        child: Text(
          'Send',
          style: TextStyle(
            fontSize: 15,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(postColor[0]), Color(postColor[1])])),
        // height: MediaQuery.of(context).size.height * 0.55,
        child: Column(
          children: [
            avatarPost(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                userNamePost(),
                timePost(),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            contentPost(),
            SizedBox(
              height: 10,
            ),
            textBox(),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                cancelButton(context),
                sendButton(),
              ],
            )
          ],
        ),
      ),
    );
  }
}
