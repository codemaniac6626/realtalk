import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:realtalk/app/authentication/auth_service.dart';
import 'package:realtalk/app/user/my_coins.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/main.dart';
import 'package:realtalk/store.dart';
import 'my_posts.dart';

class OthersProfilePage extends StatefulWidget {
  final String profileEmail;
  OthersProfilePage({this.profileEmail});
  @override
  _OthersProfilePageState createState() => _OthersProfilePageState();
}

class _OthersProfilePageState extends State<OthersProfilePage>
    with SingleTickerProviderStateMixin {
  TabController userProfilePageTabController;

  int currentIndex = 0;
  var usersFollowed = <String>[];
  List loggedInUsersTopicsOfInterest = <String>[];

  getUserInfo() async {
    var result = await Store.instance
        .collection('users')
        .doc(Auth.instance.currentUser.email)
        .get();

    try {
      loggedInUsersTopicsOfInterest =
          (result.data()['topicOfInterests'] as List)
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

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    userProfilePageTabController = TabController(
      vsync: this,
      length: 2,
    );
    getUserInfo();
  }

  @override
  void dispose() {
    userProfilePageTabController.dispose();
    super.dispose();
  }

  choiceAction(int i) async {
    switch (i) {
      case 0:
        break;
      case 1:
        break;
      case 2:
        AuthService().signOut();
        Navigator.pushNamedAndRemoveUntil(
          context,
          RootController.id,
          (route) => false,
        );
        break;
      default:
    }
  }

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

  buildPage() {}

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _scaffoldKey =
        new GlobalKey<ScaffoldState>();

    return FutureBuilder<DocumentSnapshot>(
        future:
            Store.instance.collection('users').doc(widget.profileEmail).get(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            var userData = snapshot.data;
            String _aboutUser = userData['bio'];
            String _userCountry = userData['country'];
            String _userAvatar = userData['userAvatar'];
            String _userBirthday = userData['birthDate'];
            String _userZodiac = userData['zodiac'];

            String _userName = userData['userName'] ?? '';
            List<dynamic> followers = userData['followers'];
            List<dynamic> savedPosts = userData['myPosts'];
            //List<dynamic> following = userData['following'];
            List<dynamic> _currentProfilesTopicsOfInterest =
                userData['topicOfInterests'];
            return Scaffold(
              key: _scaffoldKey,
              backgroundColor: Theme.of(context).backgroundColor,
              appBar: AppBar(
                elevation: 5,
                centerTitle: false,
                title: Text(
                  _userName,
                  textAlign: TextAlign.left,
                ),
                backgroundColor: Theme.of(context).backgroundColor,
                actions: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: TextButton(
                      onPressed: () {
                        toggleFollowUser(widget.profileEmail);
                      },
                      child: usersFollowed == null
                          ? null
                          : Text(
                              usersFollowed.contains(widget.profileEmail)
                                  ? 'Following'
                                  : 'Follow',
                              style: TextStyle(
                                  color: usersFollowed
                                          .contains(widget.profileEmail)
                                      ? Colors.pinkAccent
                                      : Colors.white70),
                            ),
                      //child: null,
                    ),
                  ),
                ],
              ),
              body: Container(
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          SizedBox(
                            height: 15,
                          ),
                          CircleAvatar(
                            radius: 55.0,
                            backgroundImage: NetworkImage(_userAvatar),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Expanded(
                      child: DefaultTabController(
                        length: 2,
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(25),
                                  bottomRight: Radius.circular(25),
                                ),
                              ),
                              child: TabBar(
                                controller: userProfilePageTabController,
                                indicator: UnderlineTabIndicator(
                                  borderSide: BorderSide(
                                      width: 3.0, color: Colors.white),
                                ),
                                tabs: [
                                  Tab(
                                    text: 'About',
                                  ),
                                  Tab(
                                    text: 'Posts',
                                  )
                                ],
                              ),
                            ),
                            Expanded(
                              child: TabBarView(
                                physics: NeverScrollableScrollPhysics(),
                                controller: userProfilePageTabController,
                                children: [
                                  ListView(
                                    children: [
                                      Container(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 30.0, horizontal: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    'About Me',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 15,
                                              ),
                                              // Bio
                                              Bio(
                                                aboutUser: _aboutUser,
                                              ),
                                              SizedBox(
                                                height: 35,
                                              ),

                                              Row(
                                                children: [
                                                  Text(
                                                    'Topics of Interest',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 20.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 10.0,
                                              ),
                                              WrapList(
                                                listTopic:
                                                    _currentProfilesTopicsOfInterest,
                                                topicsOfInterest:
                                                    loggedInUsersTopicsOfInterest,
                                              ),
                                            ], //children 1
                                          ), //column
                                        ),
                                      ),
                                    ],
                                  ),
                                  MyPosts(savedPostsList: savedPosts),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Container(
              color: Theme.of(context).backgroundColor,
            );
          }
        });
  }
}

class CoinsDisplay extends StatelessWidget {
  final int coinCount;
  CoinsDisplay({@required this.coinCount});
  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 14.0),
            child: Card(
              color: Color(0xff757575),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 5),
                    child: Text(
                      '$coinCount',
                      style: TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ),
                  Text(
                    '|',
                    style: TextStyle(
                      color: Color(0xFF4B4B4B),
                    ),
                  ),
                  GestureDetector(
                    onTapDown: (value) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyCoins(coinCount: coinCount),
                        ),
                      );
                    },
                    child: Icon(
                      Icons.add,
                      color: Color(0xFFFF8484),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 2,
            child: Image.asset('assets/Icons/coinIcon.png'),
          ),
        ],
      ),
    ]);
  }
}

class WrapList extends StatelessWidget {
  final List<String> topicsOfInterest;
  final List<dynamic> listTopic;

  WrapList({@required this.listTopic, @required this.topicsOfInterest});

  makeCard(index) {
    bool isSame = false;
    if (topicsOfInterest.contains(listTopic[index])) {
      isSame = true;
    }
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      color: isSame ? Color(0xffE7E7E7) : Color(0xFF676767),
      child: Container(
        padding: EdgeInsets.all(7),
        child: Text(
          listTopic[index],
          style: TextStyle(
            fontSize: 15,
            color: isSame ? Color(0xFF3B3B45) : Color(0xFFE7E7E7),
            letterSpacing: 0.1,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 3,
      children: List.generate(listTopic.length, (index) => makeCard(index)),
    );
  }
}

class Badges extends StatelessWidget {
  Badges({this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30.0,
      backgroundImage: NetworkImage(
        url,
      ),
    );
  }
}

class Bio extends StatefulWidget {
  final String aboutUser;
  Bio({@required this.aboutUser});
  @override
  _BioState createState() => _BioState();
}

class _BioState extends State<Bio> {
  var _isBioExpanded;

  @override
  Widget build(BuildContext context) {
    String aboutUser = widget.aboutUser;
    var _userBioSubString;
    try {
      _userBioSubString = aboutUser.substring(0, 150);
    } catch (e) {
      _userBioSubString = aboutUser;
      _isBioExpanded = true;
    }
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            style: TextStyle(color: Color(0xffe7e7e7), fontSize: 15),
            text: _isBioExpanded != null ? aboutUser : _userBioSubString,
          ),
          TextSpan(
              text: _isBioExpanded != null ? null : '  Read More',
              style: TextStyle(
                  letterSpacing: 1, fontSize: 15, fontWeight: FontWeight.bold),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  setState(() {
                    _isBioExpanded = true;
                  });
                }),
        ],
      ),
    );
  }
}

//Read More Text feature
class ExpandableText extends StatefulWidget {
  ExpandableText(this.text);

  final String text;

  @override
  _ExpandableTextState createState() => new _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return new Column(
      children: <Widget>[
        new ConstrainedBox(
          constraints: isExpanded
              ? new BoxConstraints()
              : new BoxConstraints(maxHeight: 50.0),
          child: new Text(
            widget.text,
            textAlign: TextAlign.justify,
            style: TextStyle(
              color: Colors.grey,
            ),
            softWrap: true,
            overflow: TextOverflow.clip,
          ),
        ),
        isExpanded
            ? new Container()
            : new TextButton(
                child: const Text(
                  'Read more',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                onPressed: () => setState(() => isExpanded = true),
              ),
      ],
    );
  }
}
