import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

//class chính
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.maliTextTheme(Theme.of(context).textTheme),
        //colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.blue[50],
        useMaterial3: true,
      ),
      home: ProfileCard(),
      routes: {
        '/profile': (context) => ProfileCard(),
        '/img': (context) => ImageGrid(images: _globalImages),
        '/video': (context) => VideoPage(videos: _globalVideos),
        '/post': (context) => PostPage(posts: _globalPosts),
      },
    );
  }
}

final List<String> _globalImages = [
  'assets/images/image1.jpg',
  'assets/images/image2.jpg',
  'assets/images/image3.jpg',
  'assets/images/image4.jpg',
  'assets/images/image5.jpg',
  'assets/images/image6.jpg',
  'assets/images/image7.jpg',
  'assets/images/image8.jpg',
  'assets/images/image9.jpg',
  'assets/images/image10.jpg',
  'assets/images/image11.jpg',
  'assets/images/image12.jpg',
  'assets/images/image13.jpg',
  'assets/images/CV_image.jpg',
  'assets/images/logo_HUS.jpg',
];

final List<String> _globalVideos = [
  'assets/videos/video1.mp4',
  'assets/videos/video2.mp4',
  'assets/videos/video3.mp4',
];
final List<String> _globalPosts = [
  "Bài viết 1:\nTrong tù không rượu cũng không hoa.\nCảnh đẹp đêm nay khó hững hờ.\nNgười ngắm trăng soi ngoài cửa sổ.\nTrăng nhòm khe cửa ngắm nhà thơ.",
  "Bài viết 2:\nDart là ngôn ngữ lập trình đa nền tảng, mã nguồn mở do Google phát triển. Nổi bật với cú pháp gọn gàng giống C, Java và khả năng biên dịch sang mã máy tốc độ cao, Dart là trái tim của framework Flutter, được tối ưu hóa đặc biệt cho việc xây dựng giao diện người dùng",
];

//màn hình chính
class ProfileCard extends StatefulWidget {
  const ProfileCard({super.key});

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {
  //chuyển trang
  int _curIndex = 0; //index tap hiện tại

  //hàm xử lý khi ấn tab
  void _onTabTapped(int index) {
    setState(() {
      _curIndex = index;
    });
  }

  Widget _buildProfileScreen() {
    return Scaffold(
      //truyền callback
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Colors.transparent,
        //toolbarOpacity: 1,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CoverAvatar(
                //image: 'assets/images/CV_image.jpg',
              ),
              const SizedBox(height: 105),
              ContactButton(),
              const SizedBox(height: 15),
              InforList(),
              const SizedBox(height: 20),
              TimeLine(),
            ],
            //),
          ),
        ),
      ),
    );
  }

  @override //phg thức ghi đè 1 phương thức đã có sẵn trong lớp cha (ở đây là StatelessWidget)
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      //dsach tab
      _buildProfileScreen(), //tab hồ sơ đã có sẵn trong body
      ImageGrid(images: _globalImages), //tab ảnh
      VideoPage(videos: _globalVideos), //tab video
      PostPage(posts: _globalPosts), //tab bài viết
    ];
    return Scaffold(
      body: IndexedStack(index: _curIndex, children: screens),
      //hiển thị màn hình tương ứng với tab đã chọn
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _curIndex,
        onTap: _onTabTapped,
        backgroundColor: Colors.blue[50],
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(
          color: Colors.blue,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(color: Colors.grey, fontSize: 12),
        selectedFontSize: 16,
        unselectedFontSize: 14,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.image), label: 'Ảnh'),
          BottomNavigationBarItem(icon: Icon(Icons.videocam), label: 'Video'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Bài viết'),
        ],
      ),
    );
  }
}
