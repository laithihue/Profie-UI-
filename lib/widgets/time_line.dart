import 'package:flutter/material.dart';
import 'coveravatar/avatar_.dart';

class TimeLine extends StatefulWidget {
  const TimeLine({super.key});
  @override
  State<TimeLine> createState() => _TimeLineState();
}

class _TimeLineState extends State<TimeLine> {
  bool isSubmit = false;
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    // 2. Bắt buộc phải hủy controller khi widget bị hủy để tránh rò rỉ bộ nhớ (memory leak)
    _textController.dispose();
    super.dispose();
  }

  void _submitData() {
    String userInput = _textController.text;

    if (userInput.isNotEmpty) {
      // 2. Hiển thị thông báo khi có nội dung
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Bạn đã gửi: $userInput'),
          duration: Duration(seconds: 2), // Thời gian hiển thị của SnackBar
        ),
      );

      // Xóa nội dung trong TextField sau khi gửi (tuỳ chọn)
      _textController.clear();
    } else {
      // Thông báo nếu người dùng chưa nhập gì
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Vui lòng nhập nội dung trước khi gửi!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      //trái phải 16, trên dưới 10
      child: TextField(
        controller: _textController, // Quản lý nội dung nhập vào
        onTapOutside: (event) {
          //ra ngoài mất focus
          FocusScope.of(context).unfocus();
          setState(() {
            isSubmit = !isSubmit;
          });
        },
        decoration: InputDecoration(
          prefixIcon: Avatar(image: 'assets/images/image4.jpg', radius: 15),
          hintText: "Hãy viết gì đó cho Huế ...",
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey,
              // Set your desired color here
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.blue, // Set your desired color here
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          suffixIcon: IconButton(
            style: IconButton.styleFrom(
              foregroundColor: isSubmit
                  ? Colors.blue[800]
                  : Colors.grey, // Set your desired color here
            ),
            icon: Icon(Icons.send),
            onPressed: () {
              setState(() {
                isSubmit = !isSubmit;
              });
              // Xử lý logic submit tại đây
              _submitData();
              _textController.clear(); // Xóa nội dung sau khi gửi
            },
          ),
        ),
      ),
    );
  }
}
