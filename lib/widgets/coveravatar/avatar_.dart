import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  final String image;
  final double radius;
  const Avatar({super.key, required this.image, required this.radius});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
      child: CircleAvatar(
        radius: radius, //bán kính
        backgroundImage: AssetImage(
          image,
          //'assets/images/CV_image.jpg',
        ),
      ),
    );
  }
}
