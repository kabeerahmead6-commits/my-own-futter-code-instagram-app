import 'package:flutter/material.dart';

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Stack(
            fit: StackFit.expand,
            children: [
              // இங்கு video_player package மூலம் வீடியோவை இயக்கலாம்
              Image.network('https://picsum.photos/500/900?random=${index + 20}', fit: BoxFit.cover),
              Container(color: Colors.black26),
              // வலது பக்க Icons (Like, Comment, Share)
              Positioned(
                right: 15,
                bottom: 40,
                child: Column(
                  children: [
                    const Icon(Icons.favorite, color: Colors.white, size: 32),
                    const Text('12.5K'),
                    const SizedBox(height: 20),
                    const Icon(Icons.comment, color: Colors.white, size: 32),
                    const Text('340'),
                    const SizedBox(height: 20),
                    const Icon(Icons.send, color: Colors.white, size: 32),
                  ],
                ),
              ),
              // கீழே Username & Audio Info
              Positioned(
                left: 15,
                bottom: 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(radius: 16, backgroundColor: Colors.grey),
                        const SizedBox(width: 10),
                        Text('creator_$index', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white)),
                          child: const Text('Follow', style: TextStyle(color: Colors.white)),
                        )
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text('இது ஒரு அற்புதமான Instagram Reel! 🎬✨'),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
