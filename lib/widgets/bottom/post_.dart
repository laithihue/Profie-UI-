import 'package:flutter/material.dart';

class PostPage extends StatelessWidget {
  final List<String> posts;
  const PostPage({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài viết"),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                posts[index],
                style: const TextStyle(fontSize: 16),
                softWrap: true,
              ),
            ),
          );
        },
      ),
    );
  }
}
