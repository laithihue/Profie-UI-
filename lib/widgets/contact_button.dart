import 'package:flutter/material.dart';

//tương tác
class ContactButton extends StatefulWidget {
  const ContactButton({super.key});

  @override
  State<ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<ContactButton> {
  bool isAdded = false; //chx bấm
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceEvenly, //khoảng trống trc, giữa, sau =
      children: [
        const SizedBox(width: 15),
        Expanded(
          flex: 3,
          child: ElevatedButton.icon(
            onPressed: () {
              setState(() {
                isAdded = !isAdded;
              });
            },
            icon: isAdded ? Icon(Icons.check) : Icon(Icons.person_add),
            label: Text(isAdded ? "Đã thêm" : "Thêm"),
            style: ElevatedButton.styleFrom(
              backgroundColor: isAdded
                  ? Colors.grey[350]
                  : Colors.blue.shade800, //nền
              foregroundColor: isAdded ? Colors.black : Colors.white, //chữ
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.message),
            label: Text("Nhắn tin"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade800, //nền
              foregroundColor: Colors.white, //chữ
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          flex: 1,
          child: IconButton(
            onPressed: () {
              setState(() {
                isLiked = !isLiked;
              });
            },
            icon: Icon(Icons.thumb_up),
            style: ElevatedButton.styleFrom(
              backgroundColor: isLiked
                  ? Colors.grey[350]
                  : Colors.blue.shade800, //nền
              foregroundColor: Colors.white, //chữ
            ),
          ),
        ),
        SizedBox(width: 15),
      ],
    );
  }
}
