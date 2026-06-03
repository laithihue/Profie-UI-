import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

//dsach video
class VideoPage extends StatelessWidget {
  final List<String> videos;
  const VideoPage({super.key, required this.videos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Video"),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        itemCount: videos.length,
        itemBuilder: (context, index) {
          return ListTile(
            //1 dòng ttin trong dsach
            leading: const Icon(Icons.play_circle_fill),
            title: Text('Video ${index + 1}'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => VideoPlayerPage(videoPath: videos[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

//phát video
class VideoPlayerPage extends StatefulWidget {
  final String videoPath;
  const VideoPlayerPage({super.key, required this.videoPath});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late VideoPlayerController controller;
  bool _showControls = true; //hiện nút play/pause

  @override
  void initState() {
    //khởi tạo
    super.initState();
    controller =
        VideoPlayerController.asset(widget.videoPath) //tải và phát video nào
          ..initialize().then((_) {
            //tải video, tải xong tự động phát
            setState(() {});
            controller.play(); //phát
            Future.delayed(const Duration(seconds: 3), () {
              if (mounted && controller.value.isPlaying) {
                setState(() => _showControls = false);
              }
            });
          });
    controller.addListener(_videoListener); //lắng nghe sự kiện video
  }

  void _videoListener() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    //hủy controller khi thoát trang
    controller.removeListener(_videoListener);
    controller.dispose();
    super.dispose();
  }

  //định dạng thời gian video
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Video', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    VideoPlayer(controller), //hiển thị video
                    GestureDetector(
                      //tap vào video thì hiện nút play/pause
                      onTap: () {
                        setState(() {
                          _showControls = !_showControls;
                        });
                      },
                    ),
                    if (_showControls || !controller.value.isPlaying)
                      Positioned.fill(
                        child: Container(
                          //color: Colors.black45, //nền mờ khi hiện nút
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SizedBox(
                                height: 100,
                              ), //khoảng trống trên cùng
                              IconButton(
                                icon: const Icon(
                                  Icons.pause,
                                  color: Colors.white,
                                  size: 50,
                                ),
                                onPressed: () {
                                  setState(() {
                                    controller.value.isPlaying
                                        ? controller.pause()
                                        : controller.play();
                                  });
                                },
                              ),
                              const SizedBox(),
                              Column(
                                children: [
                                  VideoProgressIndicator(
                                    controller,
                                    allowScrubbing: true,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                    colors: VideoProgressColors(
                                      playedColor: Colors.blue,
                                      backgroundColor: Colors.white54,
                                      bufferedColor: Colors.white70,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .spaceBetween, // Đẩy sang 2 bên hoặc góc tùy bạn
                                    children: [
                                      // Thời gian hiện tại bên trái
                                      Text(
                                        _formatDuration(
                                          controller.value.position,
                                        ),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      // Tổng thời gian video bên phải
                                      Text(
                                        _formatDuration(
                                          controller.value.duration,
                                        ),
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              )
            : const CircularProgressIndicator(), //nếu chx tải xong thì hiện hình xoay xoay
      ),
    );
  }
}
