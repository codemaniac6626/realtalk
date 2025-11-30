import 'package:flutter/material.dart';
import 'package:realtalk/app/post/post.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/store.dart';

class SearchResult extends StatefulWidget {
  final String chosen_topic;

  SearchResult({this.chosen_topic});
  @override
  _SearchResultState createState() => _SearchResultState();
}

class _SearchResultState extends State<SearchResult> {
  bool isFetchingSavedPosts = false;
  var savedPosts = <String>[];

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
    if (postTag == widget.chosen_topic) {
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
    print(widget.chosen_topic);
    initializeBookmarkedPosts();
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
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).backgroundColor,
        shadowColor: Theme.of(context).accentColor,
        title: Text(
          widget.chosen_topic,
          style: TextStyle(
            color: Theme.of(context).accentColor,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(25),
            bottomRight: Radius.circular(25),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
        ),
        padding: EdgeInsets.only(top: 10, bottom: 15),
        child: StreamBuilder<QuerySnapshot>(
          stream: Store.instance
              .collection("posts")
              .orderBy('postTime', descending: true)
              //.where('postTag', isEqualTo: widget.chosen_topic)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData || isFetchingSavedPosts) {
              print(isFetchingSavedPosts);
              return Center(
                child: SizedBox(
                  height: 30,
                  width: 30,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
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
      ),
    );
  }
}
