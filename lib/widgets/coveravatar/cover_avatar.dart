import 'package:flutter/material.dart';
import 'avatar_.dart';
import '../name_.dart';
//import 'package:photo_view/photo_view.dart';
import '../photo_view_page.dart';
import 'cover_.dart';

//ảnh bìa + avatar
class CoverAvatar extends StatelessWidget {
  const CoverAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none, //avatar vượt ra ngoài ảnh bìa
      children: [
        //Ảnh bìa
        GestureDetector(
          //tap vào ảnh thì full screen
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const PhotoViewPage(imagePath: 'assets/images/image8.jpg'),
              ),
            );
          },
          child: Cover(image: 'assets/images/image8.jpg'),
        ),

        //Avatar
        Positioned(
          bottom: -110, //kéo xuống
          left: 10, //sát mép trái
          child: Column(
            //avatar dọc câu ns
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                // avatar ngang tên
                children: [
                  GestureDetector(
                    //tap vào ảnh thì full screen
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PhotoViewPage(
                            imagePath: 'assets/images/image4.jpg',
                          ),
                        ),
                      );
                    },
                    child: Avatar(
                      image: 'assets/images/image4.jpg',
                      radius: 55,
                    ),
                  ),
                  SizedBox(width: 15),

                  Name(),
                ],
              ),
              SizedBox(height: 10),
              Text(
                "Cứ đi rồi sẽ đến, cứ làm rồi sẽ quen <3",
                style: TextStyle(
                  //color: Colors.grey[700],
                  fontSize: 15,
                  //fontStyle: FontStyle.italic,
                  //fontWeight: FontWeight.bold,),
                ),
              ),
              SizedBox(height: 10),
              //ContactButton(),
            ],
          ),
        ),
      ],
    );
  }
}
