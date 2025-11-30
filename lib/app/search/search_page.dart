//import 'dart:html';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/store.dart';
import 'search_result.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  var _info;
  List<String> searchTopics = [
    'Happy',
    'Life',
    'Family',
    'Other',
    'Relationships',
    'Hope',
    'Satisfied',
    'Anxious',
    'Work'
  ];

  final User _user = Auth.currentUser;

  getUserInfo() async {
    var info = await Store.instance
        .collection('users')
        .doc(_user.email.toString())
        .get();
    setState(() {
      _info = info;
    });
  }

  void initState() {
    startup();
    getUserInfo();
    super.initState();
  }

  startup() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      body: SafeArea(
        child: Container(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.count(
              crossAxisCount: 2,
              children: List.generate(searchTopics.length, (index) {
                return Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: GestureDetector(
                    onTap: () {
                      //print(searchTopics[index]);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SearchResult(
                                    chosen_topic: searchTopics[index],
                                  )));
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5,
                      shadowColor: Colors.white12,
                      color: index % 3 == 0
                          ? Color(0xFFFFEBD6)
                          : Color(0xFFFBD5E1),
                      child: Center(
                        child: Text(
                          searchTopics[index],
                          style: TextStyle(
                            color: Color(0xFF5A5A5A),
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
