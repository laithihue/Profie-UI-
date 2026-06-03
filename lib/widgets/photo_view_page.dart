//xem ảnh + zoom
import 'package:flutter/material.dart';
//import 'package:photo_view/photo_view.dart';

class PhotoViewPage extends StatelessWidget {
  final String imagePath;
  const PhotoViewPage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: InteractiveViewer(
              //cho phép zoom
              //minScale: 1.0,
              clipBehavior: Clip.none, //ko cắt ảnh khi zoom
              maxScale: 4.0,
              scaleEnabled: true,
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
          ),

          // 2. Nút dấu X đóng full screen
          Positioned(
            top: 50,
            right: 20,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () {
                Navigator.pop(context); // Thoát khỏi màn hình full screen
              },
            ),
          ),
        ],
      ),

      // GestureDetector(
      //   //tap vào ảnh thì quay lại
      //   onTap: () {
      //     Navigator.pop(context);
      //   },
      //   child: PhotoView(imageProvider: AssetImage(imagePath)), //link ảnh
      // ),
    );
  }
}
