import 'package:flutter/material.dart';

//tên
class Name extends StatelessWidget {
  const Name({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 50),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Lại Huế',
            style: TextStyle(
              fontSize: 30,
              //fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 3),
          Row(
            children: [
              Text(
                '400 người bạn',
                style: TextStyle(
                  fontSize: 16,
                  //fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 15),
              Text(
                '50 bài viết',
                style: TextStyle(
                  fontSize: 16,
                  //fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
