import 'package:flutter/material.dart';
import 'package:realtalk/app/post/post.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/store.dart';

class FeedPage extends StatefulWidget {
  @override
  _FeedPageState createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  bool isFetchingUserData = false;
  var savedPosts = <String>[];
  var usersFollowed = <String>[];
  List topicsOfInterest = <String>[];

  toggleFollowUser(String postEmail) async {
    bool isFollowingUser = usersFollowed.contains(postEmail);
    var tempUsersFollowed = [...usersFollowed];
    if (isFollowingUser) {
      await Store.updateUserFollowingStatus(
        Auth.currentUser.email,
        postEmail,
        FollowActions.un_follow,
      );
      tempUsersFollowed.remove(postEmail);
    } else {
      await Store.updateUserFollowingStatus(
        Auth.currentUser.email,
        postEmail,
        FollowActions.follow,
      );
      tempUsersFollowed.add(postEmail);
    }

    setState(() {
      usersFollowed = tempUsersFollowed;
    });
  }

  toggleSavedPostStatus(String postId) async {
    {
      bool isBookmarked = savedPosts.contains(postId);
      var tempSavedPosts = [...savedPosts];
      if (isBookmarked) {
        await Store.updatePostSavedStatus(
          Auth.currentUser.email,
          postId,
          SaveActions.un_save,
        );
        tempSavedPosts.remove(postId);
      } else {
        await Store.updatePostSavedStatus(
          Auth.currentUser.email,
          postId,
          SaveActions.save,
        );
        tempSavedPosts.add(postId);
      }

      setState(() {
        savedPosts = tempSavedPosts;
      });
    }
  }

  post(postData, postID) async {
    String postByEmail = postData['postByEmail'];
    Map<String, dynamic> userData;
    DocumentSnapshot value =
        await Store.instance.collection('users').doc(postByEmail).get();

    userData = value.data();
    String postText = postData['postText'].toString();
    String avatarImageURL = userData['userAvatar'].toString();
    String userName = userData['userName'].toString();
    Timestamp postTime = postData['postTime'];
    var postTag = postData['postTag'].toString();
    String postEmail = postData['postByEmail'].toString();
    String postMood = postData['postMood'].toString();
    List<dynamic> postColor = postData['postColor'];
    bool isBookmarked = savedPosts.contains(postID);
    bool isFollowingUser = usersFollowed.contains(postEmail);

    if (topicsOfInterest.contains(postTag)) {
      return Post(
        avatarImageURL: avatarImageURL,
        postEmail: postEmail,
        postContent: postText,
        postTime: postTime,
        postMood: postMood,
        userName: userName,
        postTag: postTag,
        postID: postID,
        isBookmarked: isBookmarked,
        isFollowing: isFollowingUser,
        onPressSavePost: toggleSavedPostStatus,
        onPressFollow: toggleFollowUser,
        postColor: [
          int.parse(postColor[0].toString()),
          int.parse(postColor[1].toString()),
        ],
      );
    } else {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    initializeLoggedInUserData();
  }

  void initializeLoggedInUserData() async {
    isFetchingUserData = true;
    var result = await Store.instance
        .collection("users")
        .doc(Auth.currentUser.email)
        .get();

    try {
      savedPosts = (result.data()['savedPosts'] as List)
          .map(
            (e) => e.toString(),
          )
          .toList();
    } on NoSuchMethodError catch (e) {
      print(e);
    }

    try {
      usersFollowed = (result.data()['following'] as List)
          .map(
            (e) => e.toString(),
          )
          .toList();
    } on NoSuchMethodError catch (e) {
      print(e);
    }

    try {
      topicsOfInterest = (result.data()['topicOfInterests'] as List)
          .map(
            (e) => e.toString(),
          )
          .toList();
    } on NoSuchMethodError catch (e) {
      print(e);
    }

    setState(
      () {
        isFetchingUserData = false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10),
      child: StreamBuilder<QuerySnapshot>(
        stream: Store.instance
            .collection("posts")
            .orderBy('postTime', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData || isFetchingUserData) {
            return SizedBox(
              height: 30,
              width: 30,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          } else {
            return ListView.builder(
              itemCount: snapshot.data.docs.length,
              itemBuilder: (context, index) {
                DocumentSnapshot ds = snapshot.data.docs[index];
                Map<String, dynamic> postData = ds.data();
                return FutureBuilder(
                  future: post(postData, ds.id),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return snapshot.data;
                    }
                    return Container();
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
