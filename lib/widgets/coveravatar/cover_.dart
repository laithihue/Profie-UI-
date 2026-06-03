import 'package:flutter/material.dart';

class Cover extends StatelessWidget {
  final String image;
  const Cover({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover, //phủ toàn bộ
        ),
      ),
    );
  }
}
