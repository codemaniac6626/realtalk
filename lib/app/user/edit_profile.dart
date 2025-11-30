import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:realtalk/app/authentication/auth_service.dart';
import 'package:realtalk/app/user/edit_profile.dart';
import 'package:realtalk/app/user/my_coins.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/main.dart';
import 'package:realtalk/store.dart';

class EditProfile extends StatefulWidget {
  @override
  _EditProfileState createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  var userData;
  String _userName;
  String _bio;
  List selectedTopics;
  List selectedMoods;
  TextEditingController t1, t2;
  var txtstyle = TextStyle(
    color: Colors.white,
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );
  List moods = [
    'Relationships',
    'Family',
    'Self Harm',
    'Friends',
    'Bullying',
    'Health',
    'Work',
    'Music',
    "Mental health",
    'Education',
    'Religion',
    'Positive',
    "My story",
    'Self care',
    'Gaming',
    'Depression',
    'Anxiety',
    'Sports',
    'Love',
    'Lonely',
    'Stress',
    'Poetry',
    'Nature',
    'Technology',
    'Movies',
    'Food',
    'Travel',
    'Meditation',
    'Exercise',
    'Space'
  ];
  List topicsOfInterest = [
    'Music',
    'Art',
    'Relationships',
    'Movies',
    'Reading',
    'Literature',
    'Anime',
    'Work',
    'Travelling',
    'Writing',
    'Fashion',
    'Space',
    'Entrepreneurship',
    'Science',
    'Astronomy',
    'Poetry',
    'Philosphy',
    'History',
    'Politics',
    'Religion',
    'Technology',
    'Singing',
    'Cars',
    'Gaming',
    'Photography',
    'Videography',
    'Animation',
    'Shopping',
    'Gardening',
    'Fitness',
    'Cooking',
    'Food',
    'Fiction',
    'Sports',
    'Language',
    'Makeup',
    'Nature',
    'Adventure',
    'Climate',
    'Architeture',
    'Pets',
    'Cosplay',
    'Aviation',
    'Business',
    'Sex',
    'Economics',
    'Finance',
    'Humor',
    'Law',
    'Storytelling',
    'News',
    'Martial Arts'
  ];
  getUserData() async {
    var temp = await Store.instance
        .collection('users')
        .doc(Auth.instance.currentUser.email)
        .get();
    setState(() {
      userData = temp.data();
      _userName = userData['displayName'];
      _bio = userData['bio'];
      selectedTopics = userData['topicOfInterests'];
      selectedMoods = userData['categories'];
      t1 = TextEditingController()..text = userData['displayName'];
      t2 = TextEditingController()..text = userData['bio'];
    });
  }

  updateProfile() async {
    await Store.instance
        .collection('users')
        .doc(Auth.instance.currentUser.email)
        .update({
      'bio': _bio,
      'displayName': _userName,
      'categories': selectedMoods,
      'topicOfInterests': selectedTopics,
    }).then((value) {
      _showMyDialog();
    });
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Success..'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Profile updated Successfully.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget editUserAvatar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(clipBehavior: Clip.none, children: [
          CircleAvatar(
            radius: 50.0,
            backgroundImage: NetworkImage(userData['userAvatar']),
          ),
          Positioned(
            top: 65,
            left: 60,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Color(0xff676767),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                IconButton(
                  color: Color(0xff676767),
                  iconSize: 20,
                  icon: Icon(Icons.edit),
                  onPressed: () {
                    //TODO
                    // SHOW THE PHOTO EDITING PAGE
                  },
                ),
              ],
            ),
          ),
        ]),
      ],
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    getUserData();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double boxHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      appBar: AppBar(
        elevation: 5,
        backgroundColor: Theme.of(context).backgroundColor,
        title: Text('Edit Profile'),
      ),
      body: userData == null
          ? Center(child: CircularProgressIndicator())
          : Container(
              height: boxHeight,
              padding: EdgeInsets.all(12),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        SizedBox(
                          height: boxHeight * 0.09,
                        ),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(8, 30, 8, 10),
                              child: ListView(
                                keyboardDismissBehavior:
                                    ScrollViewKeyboardDismissBehavior.onDrag,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "What's your name?",
                                        style: txtstyle,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  TextField(
                                    controller: t1,
                                    style: TextStyle(color: Colors.white),
                                    cursorColor: Colors.white,
                                    decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      hintText: 'Enter here',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      hintStyle: TextStyle(
                                        color: Colors.white10,
                                      ),
                                    ),
                                    onChanged: (value) {
                                      _userName = value;
                                    },
                                  ),
                                  SizedBox(
                                    height: 45,
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        'Tell your peers more about yourself',
                                        style: txtstyle,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  TextField(
                                    controller: t2,
                                    maxLines: 10,
                                    cursorColor: Colors.white,
                                    style: TextStyle(color: Colors.white),
                                    decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      focusColor: Colors.white,
                                      hintText: 'Type here....',
                                      hintStyle: TextStyle(
                                        color: Colors.white10,
                                      ),
                                    ),
                                    onChanged: (value) {
                                      _bio = value;
                                    },
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.9,
                                    child: Text(
                                      'Would you like to pick some topics that interests you?',
                                      style: txtstyle.copyWith(fontSize: 20),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Text(
                                    'Pick what you like {choose atleast 3}',
                                    style: TextStyle(
                                        color: Colors.white54, fontSize: 15),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  WrapList(
                                    listTopic: topicsOfInterest,
                                    context: context,
                                    selectedItems: selectedTopics,
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.9,
                                    child: Text(
                                      'What categories do you best reasonate with?',
                                      style: txtstyle.copyWith(fontSize: 20),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Text(
                                    'Choose categories to see posts on your feed\n{choose atleast 3}',
                                    style: TextStyle(
                                        color: Colors.white54, fontSize: 15),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  WrapList(
                                    listTopic: moods,
                                    context: context,
                                    selectedItems: selectedMoods,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                                Colors.pinkAccent),
                            elevation: MaterialStateProperty.all<double>(5),
                          ),
                          onPressed: () {
                            updateProfile();
                          },
                          child: Text(
                            'Done',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  editUserAvatar(),
                ],
              ),
            ),
    );
  }
}

class WrapList extends StatefulWidget {
  final List<dynamic> listTopic;
  List selectedItems;
  BuildContext context;
  WrapList(
      {@required this.listTopic, @required this.context, this.selectedItems});

  @override
  _WrapListState createState() => _WrapListState();
}

class _WrapListState extends State<WrapList> {
  bool checker(int index) {
    if (widget.selectedItems.length == 0 ||
        !widget.selectedItems.contains(widget.listTopic[index])) {
      return false;
    } else if (widget.selectedItems.contains(widget.listTopic[index])) {
      return true;
    } else {
      return false;
    }
  }

  makeCard(index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (checker(index)) {
            widget.selectedItems.remove(widget.listTopic[index]);
          } else {
            widget.selectedItems.add(widget.listTopic[index]);
          }
        });
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        color: !checker(index) ? Color(0xFF676767) : Color(0xFFE7E7E7),
        child: Container(
          padding: EdgeInsets.all(7),
          child: Text(
            widget.listTopic[index],
            style: TextStyle(
              fontSize: 15,
              color: !checker(index) ? Color(0xFFE7E7E7) : Color(0xFF676767),
              letterSpacing: 0.1,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 3,
      alignment: WrapAlignment.center,
      children:
          List.generate(widget.listTopic.length, (index) => makeCard(index)),
    );
  }
}
