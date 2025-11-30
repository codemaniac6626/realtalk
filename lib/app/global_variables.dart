import 'package:flutter/material.dart';

var themeDefault = ThemeData(
  backgroundColor: Color(0xFF3B3B45),
  accentColor: Colors.white,
);

// var userData = {
//   'userAvatar':
//       'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcR_UQyjIeGb4dVsXZWQmpfOUV0Ddwu4AUkg-nr-sFDx4a0lPApN',
//   'following': [],
//   'followers': [],
//   'savedPosts': [],
//   'myPosts':[],
//   'Notifications':[],
//   'bio': '',
//   'displayName': '',
//   'email': '',
//   'zodiac': '',
//   'userName': '',
//   'country':'',
//   'creationTime': Timestamp.now(),
//   'birthDate':Timestamp.now(),
// };

List<String> postGradient = ['0xffd5fffe', '0xffd5fffe'];

var notificationsList;

var postGradientList = [
  LinearGradient(colors: [
    Color(0xFFF5E8FF),
    Color(0xFFD1E1F0),
  ]),
  LinearGradient(colors: [
    Color(0xFFDAF4D9),
    Color(0xFFDAF4D9),
  ]),
  LinearGradient(colors: [
    Color(0xFFD5FFFE),
    Color(0xFFD5FFFE),
  ]),
  LinearGradient(colors: [
    Color(0xFFE5ECDC),
    Color(0xFFE5ECDC),
  ]),
  LinearGradient(colors: [
    Color(0xFFD2DFFF),
    Color(0xFFD2DFFF),
  ]),
  LinearGradient(colors: [
    Color(0xFFFCF3CC),
    Color(0xFFFCF3CC),
  ]),
];
