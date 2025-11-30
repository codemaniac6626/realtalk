import 'package:flutter/material.dart';
import 'package:realtalk/app/messages/messages_primary.dart';

class Messages extends StatefulWidget {
  static String id = 'messages';

  @override
  _MessagesState createState() => _MessagesState();
}

class _MessagesState extends State<Messages>
    with SingleTickerProviderStateMixin {
  TabController messagesTabController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    messagesTabController = TabController(vsync: this, length: 2);
  }

  @override
  void dispose() {
    messagesTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).backgroundColor,
        centerTitle: false,
        shadowColor: Theme.of(context).accentColor,
        title: Text(
          'Messages',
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
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(40.0),
          child: DefaultTabController(
            length: 2,
            child: Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              )),
              child: TabBar(
                controller: messagesTabController,
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(width: 3.0, color: Colors.white),
                  insets: EdgeInsets.symmetric(horizontal: 16.0),
                ),
                tabs: [
                  Tab(
                    text: 'Primary',
                  ),
                  Tab(
                    text: 'General',
                  )
                ],
              ),
            ),
          ),
        ),
      ),
      body: Container(
        child: TabBarView(
          controller: messagesTabController,
          physics: NeverScrollableScrollPhysics(),
          children: [
            Center(
              child: MessagingGeneral(),
            ),
            Center(
              child: Text('General'),
            ),
          ],
        ),
      ),
    );
  }
}
