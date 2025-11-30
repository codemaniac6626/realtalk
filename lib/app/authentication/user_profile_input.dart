import 'package:flutter/material.dart';
import 'package:realtalk/app/authentication/user_onboarding/page_1.dart';
import 'package:realtalk/auth.dart';
import 'package:realtalk/main.dart';
import 'package:realtalk/store.dart';

// TODO investigate necessity of below line

Timestamp _birthDate;
String _country;
String _zodiac;
List selectedTopics = [];
List selectedMoods = [];

bool isAllValid = false;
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
  'Meditation',
  'Exercise',
  'Food',
  'Travel',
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

class UserProfileInput extends StatefulWidget {
  static String id = 'userProfileInput';

  @override
  _UserProfileInputState createState() => _UserProfileInputState();
}

class _UserProfileInputState extends State<UserProfileInput> {
  User _currentUser = Auth.currentUser;

  createDocument() async {
    await Store.instance
        .collection('users')
        .doc(_currentUser.email.toString())
        .set({
      'userAvatar': userAvatarUrl,
      'following': [],
      'followers': [],
      'savedPosts': [],
      'myPosts': [],
      'notifications': [],
      'topicOfInterests': selectedTopics,
      'bio': _bio,
      'displayName': _userName,
      'email': _currentUser.email,
      'zodiac': _zodiac,
      'userName': _userName,
      'country': _country,
      'creationTime': Timestamp.now(),
      'birthDate': _birthDate,
      'categories': selectedMoods,
    }).then((value) {
      Navigator.pushReplacementNamed(context, RootController.id);
    });
  }

  int chosenIndex = 0;
  String userAvatarUrl = '';
  String _userName = '';
  String _bio = '';

  void onPickAvatar(String avatarUrl) {
    setState(
      () {
        userAvatarUrl = avatarUrl;
      },
    );
  }

  void onChangeUserName(String name) {
    setState(
      () {
        _userName = name;
      },
    );
  }

  void onChangeBio(String bio) {
    setState(
      () {
        _bio = bio;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final PageController controller = PageController(initialPage: 0);
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                scrollDirection: Axis.horizontal,
                onPageChanged: (value) {
                  setState(
                    () {
                      chosenIndex = value;
                    },
                  );
                },
                controller: controller,
                children: <Widget>[
                  Page1(
                    userAvatarUrl: userAvatarUrl,
                    onPickAvatar: onPickAvatar,
                    onChangeUserName: onChangeUserName,
                    onChangeBio: onChangeBio,
                  ),
                  input2(context),
                  input3(context),
                ],
              ),
            ),
            Stack(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: chosenIndex == 0
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      '.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: chosenIndex == 1
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      '.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: chosenIndex == 2
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap: () {
                          createDocument();
                        },
                        child: Text(
                          chosenIndex != 2 ? '' : "Done",
                          style: TextStyle(
                            color: Colors.pinkAccent,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget input2(BuildContext context) {
  return Container(
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: ListView(
        children: [
          SizedBox(
            height: 30,
          ),
          Container(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Text(
              'Would you like to pick some topics that interests you?',
              style: kTextStyle.copyWith(fontSize: 20),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Text(
            'Pick what you like (choose at least 3)',
            style: TextStyle(color: Colors.white54, fontSize: 15),
          ),
          SizedBox(
            height: 15,
          ),
          WrapList(
            listTopic: topicsOfInterest,
            context: context,
            selectedItems: selectedTopics,
          ),
        ],
      ),
    ),
  );
}

Widget input3(BuildContext context) {
  return Container(
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: ListView(
        children: [
          SizedBox(
            height: 30,
          ),
          Container(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Text(
              'What categories do you best resonate with?',
              style: kTextStyle.copyWith(fontSize: 20),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Text(
            'Choose categories to see posts on your feed\n(choose at least 3)',
            style: TextStyle(color: Colors.white54, fontSize: 15),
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
  );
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
