import 'package:flutter/material.dart';
import 'package:realtalk/app/home/home_page.dart';
import 'package:realtalk/app/post/post_page.dart';
import 'package:realtalk/app/user/user_profile_page.dart';
import 'search/search_page.dart';

class App extends StatefulWidget {
  static String id = 'app';
  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  int _selectedIndex = 0;

  List<Widget> _bottomNavbarWidgetOptions = <Widget>[
    HomePage(),
    SearchPage(),
    PostPage(),
    UserProfilePage(),
  ];

  List<BottomNavigationBarItem> _bottomNavbarIconOptions =
      <BottomNavigationBarItem>[
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      label: 'Home',
      activeIcon: Icon(Icons.home),
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.search),
      label: 'Search',
      activeIcon: Icon(Icons.search),
    ),
    BottomNavigationBarItem(
      icon: Icon(
        Icons.add_circle_outline,
        size: 35,
      ),
      label: 'Post',
      activeIcon: Icon(
        Icons.add_circle,
        size: 35,
      ),
    ),
    // BottomNavigationBarItem(
    //   icon: Icon(Icons.notifications_none),
    //   label: 'Notification',
    //   activeIcon: Icon(Icons.notifications),
    // ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      label: 'Profile',
      activeIcon: Icon(Icons.person),
    ),
  ];

  _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      body: _bottomNavbarWidgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).backgroundColor,
        iconSize: 30,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: _bottomNavbarIconOptions,
      ),
    );
  }
}
