import 'package:flutter/material.dart';
import '../photo_view_page.dart';

//ảnh dạng lưới 3 cột
class ImageGrid extends StatefulWidget {
  final List<String> images;
  const ImageGrid({super.key, required this.images});

  @override
  State<ImageGrid> createState() => _ImageGridState();
}

class _ImageGridState extends State<ImageGrid> {
  //biến cục bộ quản lý dsach ảnh
  late List<String> _curImages;
  @override
  void initState() {
    //khởi tạo
    super.initState();
    _curImages = List.from(
      widget.images,
    ); //lấy dsach ảnh từ widget cha truyền vào
  }

  Future<void> _refreshImages() async {
    //làm mới dsach ảnh (giả lập tải lại)
    await Future.delayed(const Duration(seconds: 1)); //giả lập độ trễ
    setState(() {
      _curImages = List.from(widget.images); //cập nhật lại dsach ảnh
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ảnh'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),

        //ko dính mép màn hình
        child: RefreshIndicator(
          onRefresh: _refreshImages,
          child: SingleChildScrollView(
            physics:
                const AlwaysScrollableScrollPhysics(), //cho phép kéo dù dsach ngắn
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Album',
                  //textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                GridView.builder(
                  //chỉ build ảnh khi cần hiển thị
                  shrinkWrap: true, //co chiều cao theo số ảnh
                  physics:
                      NeverScrollableScrollPhysics(), //tắt scroll riêng của GridView
                  itemCount: _curImages.length, //số lượng ảnh

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    //layout
                    crossAxisCount: 3, //số cột
                    mainAxisSpacing: 10, //k/c ngang
                    crossAxisSpacing: 10, //k/c dọc
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      //tap vào ảnh thì full screen
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                PhotoViewPage(imagePath: _curImages[index]),
                          ),
                        );
                      },

                      child: ClipRRect(
                        //cắt bo góc
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          _curImages[index],
                          fit: BoxFit.cover,
                          //color: Colors.blue
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
