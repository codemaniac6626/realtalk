import 'package:flutter/material.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/main.dart';
import 'package:realtalk/store.dart';
import 'post_card_1.dart';
import 'post_card_2.dart';
import '../global_variables.dart';

class PostCard3 extends StatefulWidget {
  final PostCard1 pc1;
  final PostCard2 pc2;
  // List<String> postGradient = ['0xffd2dfff', '0xffd2dfff'];
  PostCard3(postCard1, postCard2)
      : this.pc1 = postCard1,
        this.pc2 = postCard2;

  updatePostColor(LinearGradient gradient) {
    postGradient[0] = gradient.colors.elementAt(0).toString().substring(6, 16);
    postGradient[1] = gradient.colors.elementAt(1).toString().substring(6, 16);
  }

  @override
  _PostCard3State createState() => _PostCard3State();
}

class _PostCard3State extends State<PostCard3> {
  double _currentSliderValue = 0;
  // TODO investigate necessity of below lines
  // double _emojiHeight = 50;
  // List<String> _moodLines = [
  //   'assets/moodLines/Anxious.png',
  //   'assets/moodLines/Detached.png',
  //   'assets/moodLines/Happy.png',
  //   'assets/moodLines/Hope.png',
  //   'assets/moodLines/Lost.png',
  //   'assets/moodLines/Numb.png',
  //   'assets/moodLines/Peaceful.png',
  //   'assets/moodLines/Satisfied.png',
  // ];

  List<String> img = [
    'assets/emoji1.png',
    'assets/emoji2.png',
    'assets/emoji3.png',
    'assets/emoji4.jpg',
    'assets/emoji5.png',
  ];
  List<String> moodText = [
    'Anxious',
    'Detached',
    'Happy',
    'Hope',
    'Lost',
    'Numb',
    'Peaceful',
    'Satisfied',
  ];
  List<int> index = [1, 2, 3, 4, 5, 6, 7, 8];

  int moodIndex = 0;
  // TODO investigate necessity of below lines
  // String _imgdis = 'assets/emoji1.png';
  // String _currentMoodLine;
  post() async {
    String postText = widget.pc1.getText();
    String postTag = widget.pc2.getSelectedTag();
    String postMood = moodText[moodIndex];

    CollectionReference firestorePost = Store.instance.collection('posts');
    Map<String, dynamic> post = {
      'postTime': Timestamp.now(),
      'postText': postText,
      'postTag': postTag,
      'postMood': postMood,
      'postColor': postGradient,
      'postByEmail': Auth.currentUser.email,
    };

    DocumentReference postReference = await firestorePost.add(post);

    DocumentReference firestoreUser =
        Store.instance.collection('users').doc(Auth.currentUser.email);
    List<dynamic> myPostsList;
    await firestoreUser
        .get()
        .then((value) => myPostsList = value.data()['myPosts']);
    myPostsList.add(postReference.id);
    await firestoreUser.update({'myPosts': myPostsList});
    Navigator.popAndPushNamed(
      context,
      RootController.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO investigate necessity of below line
    // _currentMoodLine = _moodLines[0];
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            padding: EdgeInsets.only(bottom: 10),
            child: Wrap(children: [
              Text(
                'Slide to choose the line that best represents your mood',
                textAlign: TextAlign.center,
                style: TextStyle(
                  letterSpacing: 1.2,
                  color: Color(0xFF757575),
                  fontSize: 14,
                ),
              ),
            ]),
          ),
          Container(
            child: Stack(
              // clipBehavior: Clip.none,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.2,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFC0DBFC),
                        Color(0xACCBE4FC),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Image(
                    width: MediaQuery.of(context).size.height * 0.2,
                    image: AssetImage(
                        'assets/mood_lines/${moodText[moodIndex]}.png'),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    moodText[moodIndex],
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF757575),
                    ),
                  ),
                ),
                Container(
                  // padding: EdgeInsets.only(top: 0),
                  child: SliderTheme(
                    data: SliderThemeData(
                      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7),
                      trackHeight: 5,
                    ),
                    child: Slider(
                      value: _currentSliderValue,
                      min: 0,
                      max: 8,
                      activeColor: Color(0xFF4B4B4B),
                      inactiveColor: Color(0xFF9E9E9E),
                      label: _currentSliderValue.round().toString(),
                      onChanged: (double value) {
                        setState(() {
                          _currentSliderValue = value;
                          if (_currentSliderValue >= 0 &&
                              _currentSliderValue <= 1) {
                            moodIndex = 0;
                          } else if (_currentSliderValue > 1 &&
                              _currentSliderValue <= 2) {
                            moodIndex = 1;
                          } else if (_currentSliderValue > 2 &&
                              _currentSliderValue <= 3) {
                            moodIndex = 2;
                          } else if (_currentSliderValue > 3 &&
                              _currentSliderValue <= 4) {
                            moodIndex = 3;
                          } else if (_currentSliderValue > 4 &&
                              _currentSliderValue <= 5) {
                            moodIndex = 4;
                          } else if (_currentSliderValue > 5 &&
                              _currentSliderValue <= 6) {
                            moodIndex = 5;
                          } else if (_currentSliderValue > 6 &&
                              _currentSliderValue <= 7) {
                            moodIndex = 6;
                          } else {
                            moodIndex = 7;
                          }
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                primary: Color(0xFFFF8484),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(10.0),
                  ),
                ),
              ),
              onPressed: () {
                FocusScopeNode currentFocus = FocusScope.of(context);

                if (!currentFocus.hasPrimaryFocus) {
                  currentFocus.unfocus();
                }
                setState(() {
                  //TO-DO
                  // post
                  post();
                });
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    'Post',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
