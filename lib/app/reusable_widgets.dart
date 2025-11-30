import 'package:flutter/material.dart';
import 'package:realtalk/app/messages/messages.dart';
import 'package:realtalk/my_flutter_app_icons.dart';

class ReusableWidgets {
  static defaultAppBar(BuildContext context) {
    return AppBar(
      leading: Tab(
        icon: Image.asset("assets/Icons/RealTalkLogo.png"),
      ),
      elevation: 0,
      title: Text('RealTalk'),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.pushNamed(context, Messages.id);
          },
          icon: Icon(MyFlutterApp.DM_Icon),
          iconSize: 30,
        ),
      ],
      backgroundColor: Theme.of(context).backgroundColor,
    );
  }
}
