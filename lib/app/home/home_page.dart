import 'package:flutter/material.dart';
import 'package:realtalk/app/home/Friend/friend_page.dart';
import 'package:realtalk/app/home/feed/feed.dart';
import 'package:realtalk/app/messages/messages.dart';
import 'package:realtalk/my_flutter_app_icons.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  TabController homePageTabBarController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    homePageTabBarController = TabController(vsync: this, length: 2);
  }

  @override
  void dispose() {
    homePageTabBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Tab(
          icon: Image.asset("assets/Icons/RealTalkLogo.png"),
        ),
        elevation: 0,
        title: Text('RealTalk'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                Messages.id,
              );
              // Navigator.push(context,
              //     MaterialPageRoute(builder: (context) => OthersProfilePage()));
            },
            icon: Icon(MyFlutterApp.DM_Icon),
            iconSize: 30,
          ),
        ],
        backgroundColor: Theme.of(context).backgroundColor,
      ),
      backgroundColor: Theme.of(context).backgroundColor,
      body: DefaultTabController(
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
                controller: homePageTabBarController,
                indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(width: 3.0, color: Colors.white),
                    insets: EdgeInsets.symmetric(horizontal: 16.0)),
                tabs: [
                  Tab(
                    text: 'Feed',
                  ),
                  Tab(
                    text: 'Friends',
                  )
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                controller: homePageTabBarController,
                children: [
                  FeedPage(),
                  FriendPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
