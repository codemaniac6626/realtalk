import 'package:flutter/material.dart';

class PostCard2 extends StatefulWidget {
  String _selectedTag;
  int _currentIndex = 0;
  PostCard2() {
    this._selectedTag = 'Relationships';
  }
  getSelectedTag() {
    return _selectedTag;
  }

  @override
  _PostCard2State createState() => _PostCard2State();
}

class _PostCard2State extends State<PostCard2> {
  var _postTagList = [
    'Relationships',
    'Family',
    'Self Harm',
    '  Friends  ',
    'Bullying',
    '   Health   ',
    '  Work  ',
    '   Music   ',
    '   Mental_Health   ',
    '   Education   ',
    'Religion',
    'Positive',
    '  My_Story  ',
    'Self_Care',
    'Gaming',
    'Depression',
    'Anxiety',
    'Sports',
    'love',
    'lonely',
    '  stress  ',
    '   poetry   ',
    '  nature  ',
    '      technology      ',
    '      movies      ',
    ' meditation ',
    '  exercise  ',
    ' food ',
    '     travel     ',
    '     space     '
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        child: Column(
          children: [
            Container(
              height: 50,
              padding: EdgeInsets.only(top: 10),
              child: Center(
                child: Text(
                  widget._selectedTag.replaceAll(RegExp(r"_+"), " "),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              padding: EdgeInsets.only(top: 20),
              height: MediaQuery.of(context).size.height * 0.425,
              child: SingleChildScrollView(
                child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(_postTagList.length, (index) {
                      return GestureDetector(
                        onTapDown: (tapDownDetails) {
                          setState(() {
                            widget._currentIndex = index;
                            widget._selectedTag = _postTagList[index]
                                .replaceAll(RegExp(r"\s+"), "")
                                .replaceAll(RegExp(r"_+"), " ");
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: widget._currentIndex == index
                                ? Color(0xff4b4b4b)
                                : null,
                            border: Border.all(
                              color: widget._currentIndex == index
                                  ? Color(0xff4b4b4b)
                                  : Color(0xff757575),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              _postTagList[index]
                                  .replaceAll(RegExp(r"_+"), " "),
                              style: TextStyle(
                                fontSize: 15,
                                color: widget._currentIndex == index
                                    ? Colors.white
                                    : Color(0xff757575),
                              ),
                            ),
                          ),
                        ),
                      );
                    })),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
