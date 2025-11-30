// import 'package:flutter/material.dart';

// class MyPosts extends StatefulWidget {
//   @override
//   _MyPostsState createState() => _MyPostsState();
// }

// class _MyPostsState extends State<MyPosts> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//         child: SingleChildScrollView(
//       child: Column(
//         children: [
//           Text('MyPosts'),
//         ],
//       ),
//     ));
//   }
// }

import 'package:flutter/material.dart';
import 'package:realtalk/app/post/post.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/store.dart';

class MyPosts extends StatefulWidget {
  final List savedPostsList;
  MyPosts({this.savedPostsList});
  @override
  _MyPostsState createState() => _MyPostsState();
}

class _MyPostsState extends State<MyPosts> {
  bool isFetchingSavedPosts = false;
  var savedPosts = <String>[];
  List<List> myPostsList = [];

  toggleSavedPostStatus(String postId) async {
    {
      bool isBookmarked = savedPosts.contains(postId);
      var tempSavedPosts = [...savedPosts];
      if (isBookmarked) {
        tempSavedPosts.remove(postId);
        await Store.instance
            .collection('users')
            .doc(Auth.currentUser.email)
            .update({
          'savedPosts': tempSavedPosts,
        });
      } else {
        tempSavedPosts.add(postId);
        await Store.instance
            .collection('users')
            .doc(Auth.currentUser.email)
            .update({
          'savedPosts': tempSavedPosts,
        });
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
    if (widget.savedPostsList.contains(postID)) {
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
        isFollowing: false,
        onPressFollow: null,
        onPressSavePost: toggleSavedPostStatus,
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
    initializeBookmarkedPosts();
    myPosts();
  }

  getData(String docID) {
    return Store.instance.collection('posts').doc(docID).get();
  }

  myPosts() async {
    for (var docID in widget.savedPostsList) {
      DocumentSnapshot data = await getData(docID);
      setState(() {
        myPostsList.add([docID, data.data()]);
      });
    }
    print(myPostsList);
  }

  void initializeBookmarkedPosts() async {
    isFetchingSavedPosts = true;
    var result = await Store.instance
        .collection("users")
        .doc(Auth.currentUser.email)
        .get();

    var savedPostsOfUser = (result.data()['savedPosts'] as List)
        .map(
          (e) => e.toString(),
        )
        .toList();

    setState(
      () {
        isFetchingSavedPosts = false;
        savedPosts = savedPostsOfUser;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10),
      child: myPostsList.length != widget.savedPostsList.length
          ? Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: widget.savedPostsList.length,
              itemBuilder: (context, index) {
                return FutureBuilder(
                  future: post(myPostsList[index][1], myPostsList[index][0]),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return snapshot.data;
                    }
                    return Container();
                  },
                );
              },
            ),
    );
  }
}
