import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  const Avatar({
    Key key,
    @required this.image,
    this.onPress,
    this.color,
    this.radius = 30,
    this.indicator,
  }) : super(key: key);

  final ImageProvider image;
  final void Function() onPress;
  final Color color;
  final double radius;
  final Icon indicator;

  @override
  Widget build(
    BuildContext context,
  ) {
    return IconButton(
      iconSize: radius * 2,
      padding: EdgeInsets.zero,
      onPressed: onPress,
      icon: Stack(
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: radius,
            backgroundImage: image,
          ),
          Visibility(
            visible: indicator != null,
            child: Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                child: indicator,
                height: 15,
                width: 15,
                decoration: BoxDecoration(
                  color: Color(
                    0xFFFF8484,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
