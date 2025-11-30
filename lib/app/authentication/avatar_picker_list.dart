import 'package:flutter/material.dart';
import 'package:realtalk/app/authentication/avatar.dart';

class AvatarPickerList extends StatelessWidget {
  static const cdnUrl = 'https://realtalk-418c6.web.app/';
  static const avatarImages = <String>[
    'Girl1.png',
    'Girl2.png',
    'Girl3.png',
    'Girl4.png',
    'Girl5.png',
    'Girl6.png',
    'Girl7.png',
    'Girl8.png',
    'Men1.png',
    'Men2.png',
    'Men3.png',
    'Men4.png',
    'Men5.png',
    'Men6.png',
    'Men7.png',
    'Men8.png'
  ];

  final String pickedAvatarUrl;
  final void Function(String) onPick;

  const AvatarPickerList({
    Key key,
    @required this.pickedAvatarUrl,
    @required this.onPick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: avatarImages.length,
      itemBuilder: (context, index) {
        final imageUrl = '$cdnUrl${avatarImages[index]}';
        bool isPicked = imageUrl == pickedAvatarUrl;
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
          ),
          child: Avatar(
            color: Colors.amberAccent,
            indicator: isPicked
                ? Icon(
                    Icons.done,
                    size: 11,
                    color: Colors.white,
                  )
                : null,
            image: NetworkImage(
              imageUrl,
            ),
            onPress: () {
              onPick(
                imageUrl,
              );
            },
          ),
        );
      },
    );
  }
}
