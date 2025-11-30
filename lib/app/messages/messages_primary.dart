import 'package:flutter/material.dart';
import 'chat_room.dart';

class MessagingGeneral extends StatelessWidget {
  final String url =
      'https://images.pexels.com/photos/213780/pexels-photo-213780.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500';
  final String name = 'Morgan Lee';
  final String message = 'Sent you a message. Hope you are fine and happy';
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 9, top: 10),
      child: ListView(
        children: <Widget>[
          Row(
            children: <Widget>[
              CircleAvatar(
                backgroundImage: NetworkImage(url),
                radius: 40,
              ),
              SizedBox(
                width: 8,
              ),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatRoom(
                        name: name,
                      ),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 3,
                    ),
                    Text(
                      message.substring(0, 20),
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w300),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
