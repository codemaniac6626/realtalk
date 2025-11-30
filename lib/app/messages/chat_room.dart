import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:realtalk/store.dart';

String msg;
List<String> chats = [];
final messageTextController = TextEditingController();
// TODO investigate necessity of below line
// String _ans = '';

class ChatRoom extends StatefulWidget {
  final String name;
  final bool isOnline;
  ChatRoom({this.name, this.isOnline = true});
  @override
  _ChatRoomState createState() => _ChatRoomState();
}

class _ChatRoomState extends State<ChatRoom> {
  void initState() {
    startup();
    super.initState();
  }

  startup() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
  }

  Future<void> send(String msg) async {
    await Store.instance
        .collection('chatrooms')
        .doc('chatroom-1')
        .collection('chats')
        .add({
      'to': 'rahul',
      'from': 'chirag',
      'message': msg,
      'timestamp': DateTime.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).backgroundColor,
        title: ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(
              'assets/google.png',
            ),
            backgroundColor: Colors.transparent,
          ),
          title: Text(
            widget.name,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          subtitle: widget.isOnline
              ? Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: Colors.green,
                      size: 10,
                    ),
                    Text(
                      " online",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: Colors.red,
                      size: 10,
                    ),
                    Text(
                      " offline",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
        ),
        actions: [
          myPopMenu(),
        ],
      ),
      body: Container(
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder(
                stream: Store.instance
                    .collection('chatrooms')
                    .doc('chatroom-1')
                    .collection('chats')
                    .orderBy('timestamp', descending: false)
                    .snapshots(),
                builder: (BuildContext context,
                    AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (!snapshot.hasData) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return ListView(
                    children: snapshot.data.docs.map((document) {
                      return TextMessage(
                        text: document['message'],
                        sender: document['from'],
                      );
                    }).toList(),
                  );
                },
              ),
            ),
            Row(
              children: [
                Expanded(child: TextFieldState()),
                IconButton(
                  icon: Icon(Icons.arrow_forward_rounded),
                  onPressed: () async {
                    await send(messageTextController.text);
                    messageTextController.clear();
                    // setState(() {
                    //   chats.add(msg);
                    // });
                  },
                  color: Colors.white,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TextFieldState extends StatelessWidget {
  String ans = '';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        autofocus: false,
        minLines: 1,
        maxLines: 8,
        keyboardType: TextInputType.multiline,
        controller: messageTextController,
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        cursorHeight: 26,
        decoration: InputDecoration(
          hintText: 'Type your msg here..',
          hintStyle: TextStyle(
            color: Colors.grey,
          ),
          border: InputBorder.none,
        ),
        onChanged: (value) {
          ans = value;
          msg = ans;
        },
      ),
    );
  }
}

class TextMessage extends StatelessWidget {
  final String text;
  final String sender;
  TextMessage({this.text, this.sender});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: sender == 'chirag'
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: <Widget>[
          Material(
            borderRadius: sender == 'chirag'
                ? BorderRadius.only(
                    topLeft: Radius.circular(30.0),
                    bottomLeft: Radius.circular(30.0),
                    bottomRight: Radius.circular(30.0))
                : BorderRadius.only(
                    bottomLeft: Radius.circular(30.0),
                    bottomRight: Radius.circular(30.0),
                    topRight: Radius.circular(30.0),
                  ),
            elevation: 5.0,
            color: sender == 'chirag' ? Colors.lightBlueAccent : Colors.white,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
              child: Text(
                text,
                style: TextStyle(
                  color: sender == 'chirag' ? Colors.white : Colors.black54,
                  fontSize: 15.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget myPopMenu() {
  return PopupMenuButton(
    onSelected: (value) {},
    itemBuilder: (context) => [
      PopupMenuItem(
        value: 1,
        child: Row(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 2, 8, 2),
              child: Icon(
                Icons.print,
                color: Colors.black,
              ),
            ),
            Text('Print')
          ],
        ),
      ),
      PopupMenuItem(
        value: 2,
        child: Row(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 2, 8, 2),
              child: Icon(
                Icons.share,
                color: Colors.black,
              ),
            ),
            Text('Share')
          ],
        ),
      ),
      PopupMenuItem(
        value: 3,
        child: Row(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 2, 8, 2),
              child: Icon(
                Icons.add_circle,
                color: Colors.black,
              ),
            ),
            Text('Add')
          ],
        ),
      ),
    ],
  );
}
