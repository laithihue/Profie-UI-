import 'package:flutter/material.dart';
import 'coveravatar/avatar_.dart';

//id, email, học vấn
class InforItems extends StatelessWidget {
  final IconData icon;
  //final String title;
  final String value;

  const InforItems({
    super.key,
    required this.icon,
    //required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      //mỗi hàng là icon + title + value
      children: [
        SizedBox(width: 15),
        Icon(icon, color: Colors.black),
        SizedBox(width: 15),
        Column(
          //các ttin
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(value, style: TextStyle(fontSize: 16))],
        ),
      ],
    );
  }
}

//dsach chứa ttin
class InforList extends StatelessWidget {
  const InforList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Padding(
          padding: EdgeInsets.only(left: 15),
          child: Text(
            'Thông tin cá nhân',
            //textAlign: TextAlign.start,
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 10),
        InforItems(
          icon: Icons.location_on,
          //title: "Địa chỉ",
          value: "Thanh Xuân, HN",
        ),
        SizedBox(height: 10),
        InforItems(
          icon: Icons.email,
          //title: "Email",
          value: "huelait@gmail.com",
        ),
        SizedBox(height: 10),
        InforItems(
          icon: Icons.school,
          //title: "Học vấn",
          value: "ĐH KHTN - ĐHQGHN",
        ),
        SizedBox(height: 15),
        Padding(
          padding: EdgeInsets.only(left: 15),
          child: Text(
            'Giáo dục',
            //textAlign: TextAlign.start,
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10, right: 3),
              child: Avatar(image: 'assets/images/logo_HUS.jpg', radius: 17),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                "Trường Đại học Khoa học Tự nhiên, Đại học Quốc gia Hà Nội",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
