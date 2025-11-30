import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:realtalk/app/post/comment_post.dart';
import 'package:realtalk/app/user/others_profile.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/my_flutter_app_icons.dart';
import 'package:realtalk/store.dart';

class Post extends StatefulWidget {
  final String avatarImageURL;
  final String userName;
  final String postContent;
  final Timestamp postTime;
  final String postTag;
  final List<int> postColor;
  final String postMood;
  final String postEmail;
  final String postID;
  final bool isBookmarked;
  final bool isFollowing;
  final Function(String) onPressSavePost;
  final Function(String) onPressFollow;

  Post({
    Key key,
    @required this.avatarImageURL,
    @required this.postContent,
    @required this.postTime,
    @required this.userName,
    @required this.postTag,
    @required this.postColor,
    @required this.postEmail,
    @required this.postMood,
    @required this.postID,
    @required this.isBookmarked,
    @required this.isFollowing,
    @required this.onPressFollow,
    @required this.onPressSavePost,
  }) : super(key: key);

  @override
  _PostState createState() => _PostState();
}

class _PostState extends State<Post> {
  TextEditingController t;
  bool isLiked = false;

  Widget avatarPost() {
// child: GestureDetector(
//                     onTap: () {
//                       Auth.instance.currentUser.email != widget.postEmail
//                           ? Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => OthersProfilePage(
//                                   profileEmail: widget.postEmail,
//                                 ),
//                               ),
//                             )
//                           : {};
//                     },

    return GestureDetector(
      onTap: () {
        if (Auth.instance.currentUser.email != widget.postEmail) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => OthersProfilePage(
                profileEmail: widget.postEmail,
              ),
            ),
          );
        }
      },
      child: Container(
        child: Align(
          alignment: Alignment.topLeft,
          child: CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(widget.avatarImageURL),
          ),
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
          widget.userName,
          style: TextStyle(
            fontSize: 15,
            color: Color(0xFF5A5A5A),
          ),
        ),
      ),
    );
  }

  Container contentPost() {
    return Container(
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          widget.postContent,
          style: TextStyle(
            fontSize: 18,
            color: Color(0xFF5A5A5A),
          ),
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
    var timeDiff = dateTimeNow.difference(widget.postTime.toDate());
    var timeAgo = convertDateTimeToPostTime(timeDiff);
    return Container(
      padding: EdgeInsets.fromLTRB(0, 10, 0, 0),
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          '${timeAgo[0].toString()} ${timeAgo[1].toString()} ago',
          style: TextStyle(
            color: Color(0xFF757575),
            fontSize: 12.0,
          ),
        ),
      ),
    );
  }

  IconButton likeButton() {
    return IconButton(
      icon: isLiked ? Icon(Icons.favorite) : Icon(Icons.favorite_border),
      color: isLiked ? Color(0xffed8282) : Colors.grey[700],
      onPressed: () {
        setState(() {
          isLiked = isLiked ? false : true;
        });
      },
    );
  }

  Container commentButton() {
    return Container(
      child: IconButton(
          icon: Icon(
            MyFlutterApp.DM_Icon,
            size: 24,
            color: Colors.grey[700],
          ),
          onPressed: () {
            showDialog(
                context: context,
                builder: (context) => Dialog(
                      clipBehavior: Clip.hardEdge,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20))),
                      child: CommentPost(
                          postEmail: widget.postEmail,
                          avatarImageURL: widget.avatarImageURL,
                          postContent: widget.postContent,
                          postTime: widget.postTime,
                          userName: widget.userName,
                          postColor: widget.postColor),
                    ));
          }),
    );
  }

  bool checker(List temp) {
    if (temp.contains(widget.postID)) {
      return true;
    } else {
      return false;
    }
  }

  Container bookmarkButton() {
    return Container(
      child: IconButton(
        icon: widget.isBookmarked
            ? Icon(Icons.bookmark)
            : Icon(Icons.bookmark_border),
        color: Colors.grey[700],
        onPressed: () {
          this.widget.onPressSavePost(
                widget.postID,
              );
        },
      ),
    );
  }

  Future<void> _showMyDialog() async {
    String ans;
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Report User'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                TextField(
                  controller: t,
                  maxLines: 6,
                  keyboardType: TextInputType.multiline,
                  style: TextStyle(color: Colors.black),
                  onChanged: (value) {
                    ans = value;
                  },
                  decoration: InputDecoration(
                    hintText: "Type Here....",
                    hintStyle: TextStyle(
                      color: Colors.grey,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Colors.blueAccent, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Colors.blueAccent, width: 2),
                    ),
                    border: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Colors.blueAccent, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Dismiss'),
            ),
            TextButton(
              child: Text('Report'),
              onPressed: () async {
                await Store.instance.collection("Reports").add({
                  "reportBy": Auth.currentUser.email.toString(),
                  "reportAgainst": widget.postEmail,
                  "reportMessage": ans,
                });

                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget modalBottomSheetcontent() {
    return widget.postEmail == Auth.instance.currentUser.email
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {},
                child: ListTile(
                  tileColor: Colors.transparent,
                  leading: Icon(
                    Icons.delete_outline,
                    color: Colors.white,
                  ),
                  title: Text(
                    'Delete Post',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),
            ],
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  _showMyDialog();
                },
                child: ListTile(
                  tileColor: Colors.transparent,
                  leading: Icon(
                    Icons.report_gmailerrorred_outlined,
                    color: Colors.white,
                  ),
                  title: Text(
                    'Report User',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OthersProfilePage(
                        profileEmail: widget.postEmail,
                      ),
                    ),
                  );
                },
                child: ListTile(
                  tileColor: Colors.transparent,
                  leading: Icon(
                    Icons.person_outline,
                    color: Colors.white,
                  ),
                  title: Text(
                    'View Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),
            ],
          );
  }

  Container moreButton() {
    return Container(
      child: IconButton(
          icon: Icon(Icons.more_vert),
          color: Colors.grey[700],
          onPressed: () {
            //_showMyDialog();
            showModalBottomSheet<void>(
              backgroundColor: Colors.transparent,
              context: context,
              builder: (BuildContext context) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    color: Color(0xFF3B3B45),
                  ),
                  height: widget.postEmail != Auth.instance.currentUser.email
                      ? 125
                      : 70,
                  child: modalBottomSheetcontent(),
                );
              },
            );
          }),
    );
  }

  Expanded tagLabel() {
    return Expanded(
      child: Text(
        '${widget.postTag}',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xFF5A5A5A),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Container(
        padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(widget.postColor[0]),
                  Color(widget.postColor[1])
                ])),
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset("assets/moodLines/${widget.postMood}.png"),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Row(
                    children: [
                      avatarPost(),
                      SizedBox(
                        width: 10,
                      ),
                      Visibility(
                        visible: widget.postEmail != Auth.currentUser.email,
                        child: TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor: Colors.black.withOpacity(0.1)),
                          onPressed: () {
                            widget.onPressFollow(
                              widget.postEmail,
                            );
                          },
                          child:
                              Text(widget.isFollowing ? 'Unfollow' : 'Follow'),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ), // Avatar Container
            userNamePost(), // User Name Container
            contentPost(), // Post Content Container
            timePost(), // Time of the post Container
            Container(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //likeButton(),
                  commentButton(),
                  tagLabel(),
                  bookmarkButton(),
                  moreButton(),
                ], // Row Children
              ),
            ),
          ],
        ),
      ),
    );
  }
}
