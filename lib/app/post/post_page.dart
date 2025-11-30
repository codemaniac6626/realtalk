import 'dart:math';

import 'package:flutter/material.dart';
import 'post_card_1.dart';
import 'post_card_2.dart';
import 'post_card_3.dart';

import '../global_variables.dart';

class PostPage extends StatefulWidget {
  @override
  _PostPageState createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  final _titleOptions = [
    "What's on your mind?",
    "Choose a category",
    "How are you doing?"
  ];

  // TODO investigate necessity of below line
  // var _post = {
  //   'postText': '',
  //   'postTags': '',
  //   'postMood': 0,
  // };

  int _titleIndex = 0;
  int _postProgressIndex = 0;
  List<double> _postProgressValues = [0.25, 0.5, 0.75];

  double _boxHeight;
  double _boxWidth;

  ScrollController _scrollController;

  PostCard1 _postCard1 = new PostCard1();
  PostCard2 _postCard2 = new PostCard2();
  PostCard3 _postCard3;
  var _postCardsList;

  int _postColorIndex;
  List<LinearGradient> _postGradientList = postGradientList;

  @override
  void initState() {
    super.initState();
    _scrollController = new ScrollController();
    _postColorIndex = Random().nextInt(_postGradientList.length);
    // TODO investigate necessity of below lines
    // _bottomPostNagigationList = [
    //   Container(),
    //   Container(),
    //   Container(
    //     alignment: Alignment.centerRight,
    //     child: RaisedButton(
    //       shape: RoundedRectangleBorder(
    //           borderRadius: BorderRadius.all(Radius.circular(10.0))),
    //       color: Color(0xFFFF8484),
    //       onPressed: () {
    //         FocusScopeNode currentFocus = FocusScope.of(context);

    //         if (!currentFocus.hasPrimaryFocus) {
    //           currentFocus.unfocus();
    //         }
    //         setState(() {
    //           //TO-DO
    //           // post
    //         });
    //       },
    //       child: Row(
    //         crossAxisAlignment: CrossAxisAlignment.center,
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text(
    //             'Post',
    //             style: TextStyle(color: Colors.white),
    //           ),
    //         ],
    //       ),
    //     ),
    //   )
    // ];
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // TODO investigate necessity of below line
  // var _bottomPostNagigationList;

  @override
  Widget build(BuildContext context) {
    _postCard3 = new PostCard3(_postCard1, _postCard2);
    _postCardsList = [
      _postCard1,
      _postCard2,
      _postCard3,
    ];

    _boxHeight = MediaQuery.of(context).size.height * 0.55;
    _boxWidth = MediaQuery.of(context).size.width * 0.75;

    _postCard3.updatePostColor(_postGradientList[_postColorIndex]);

    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);

        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: Scaffold(
          backgroundColor: Theme.of(context).backgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).backgroundColor,
            elevation: 0,
            title: Text(
              '${_titleOptions[_titleIndex]}',
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 27),
                      child: LinearProgressIndicator(
                        backgroundColor: Colors.grey,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 5,
                        value: _postProgressValues[_postProgressIndex],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              child: Stack(
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.circle,
                                      color: Colors.white,
                                    ),
                                    iconSize: 38,
                                    onPressed: () {},
                                  ),
                                  Positioned(
                                    left: 3,
                                    top: 3,
                                    child: IconButton(
                                        icon: Icon(Icons.create),
                                        onPressed: () {
                                          FocusScopeNode currentFocus =
                                              FocusScope.of(context);

                                          if (!currentFocus.hasPrimaryFocus) {
                                            currentFocus.unfocus();
                                          }
                                          setState(() {
                                            _postProgressIndex = 0;
                                            _titleIndex = 0;
                                            _scrollController.animateTo(
                                                (_postProgressIndex) *
                                                    _boxWidth,
                                                duration:
                                                    Duration(milliseconds: 500),
                                                curve: Curves.fastOutSlowIn);
                                          });
                                        }),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Write Post',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(
                              child: Stack(
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.circle,
                                      color: _titleIndex >= 1
                                          ? Colors.white
                                          : Colors.grey,
                                    ),
                                    iconSize: 38,
                                    onPressed: () {},
                                  ),
                                  Positioned(
                                    left: 3,
                                    top: 3,
                                    child: IconButton(
                                        icon: Icon(Icons.local_offer),
                                        onPressed: () {
                                          FocusScopeNode currentFocus =
                                              FocusScope.of(context);

                                          if (!currentFocus.hasPrimaryFocus) {
                                            currentFocus.unfocus();
                                          }
                                          setState(() {
                                            _postProgressIndex = 1;
                                            _titleIndex = 1;
                                            _scrollController.animateTo(
                                                (_postProgressIndex) *
                                                    _boxWidth,
                                                duration:
                                                    Duration(milliseconds: 500),
                                                curve: Curves.fastOutSlowIn);
                                          });
                                        }),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Add Tags',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(
                              child: Stack(
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.circle,
                                      color: _titleIndex >= 2
                                          ? Colors.white
                                          : Colors.grey,
                                    ),
                                    iconSize: 38,
                                    onPressed: () {},
                                  ),
                                  Positioned(
                                    left: 3,
                                    top: 3,
                                    child: IconButton(
                                        icon:
                                            Icon(Icons.sentiment_satisfied_alt),
                                        onPressed: () {
                                          FocusScopeNode currentFocus =
                                              FocusScope.of(context);

                                          if (!currentFocus.hasPrimaryFocus) {
                                            currentFocus.unfocus();
                                          }
                                          setState(() {
                                            _postProgressIndex = 2;
                                            _titleIndex = 2;
                                            _scrollController.animateTo(
                                                (_postProgressIndex) *
                                                    _boxWidth,
                                                duration:
                                                    Duration(milliseconds: 500),
                                                curve: Curves.fastOutSlowIn);
                                          });
                                        }),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Add Mood',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  height: _boxHeight * 1.1,
                  child: ListView.builder(
                      padding: EdgeInsets.only(right: 40),
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 3,
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int i) {
                        return AbsorbPointer(
                          absorbing: i == _titleIndex ? false : true,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Container(
                                width: _boxWidth,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient:
                                        _postGradientList[_postColorIndex]),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 20, right: 20, left: 20, top: 10),
                                  child: Container(
                                    height: _boxHeight * 0.8,
                                    child: _postCardsList[i],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                ),
                SizedBox(
                  height: 15,
                ),
                Padding(
                  padding:
                      EdgeInsets.only(right: 15, left: 15, top: 5, bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      _postGradientList.length,
                      (index) => RawMaterialButton(
                        splashColor: Colors.transparent,
                        onPressed: () {
                          FocusScopeNode currentFocus = FocusScope.of(context);

                          if (!currentFocus.hasPrimaryFocus) {
                            currentFocus.unfocus();
                          }
                          setState(() {
                            _postColorIndex = index;
                            _postCard3.updatePostColor(
                                _postGradientList[_postColorIndex]);
                          });
                        },
                        constraints:
                            BoxConstraints(minHeight: 30, minWidth: 30),
                        child: Container(
                          height: _postColorIndex == index ? 35 : 25,
                          width: _postColorIndex == index ? 35 : 25,
                          decoration: BoxDecoration(
                            border: _postColorIndex == index
                                ? Border.all(color: Color(0xFFFF8484), width: 3)
                                : null,
                            borderRadius: BorderRadius.circular(30),
                            gradient: _postGradientList[index],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
