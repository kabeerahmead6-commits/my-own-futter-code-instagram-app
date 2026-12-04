import 'package:flutter/material.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  // மாதிரி தரவுகள் (Firebase இணைத்ததும் அங்கிருந்து வரும்)
  List> posts = [
    {
      "username": "tamil_tech",
      "userImg": "https://i.pravatar.cc/150?img=1",
      "postImg": "https://picsum.photos/500/500?random=1",
      "caption": "புதிய Flutter App உருவாக்கிக்கொண்டிருக்கிறேன்! 🚀🔥",
      "likes": 124,
      "isLiked": false,
    },
    {
      "username": "chennai_foodie",
      "userImg": "https://i.pravatar.cc/150?img=2",
      "postImg": "https://picsum.photos/500/500?random=2",
      "caption": "சூடான பிரியாணி மற்றும் மழை! 😍🍛",
      "likes": 540,
      "isLiked": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Instagram',
          style: TextStyle(fontFamily: 'Billabong', fontSize: 32, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
          IconButton(icon: const Icon(Icons.send_outlined), onPressed: () {}), // DM Chat
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. STORIES SECTION
            SizedBox(
              height: 105,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 8,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Colors.purple, Colors.orange, Colors.red],
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=${index + 10}'),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(index == 0 ? 'Your Story' : 'user_$index', style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),
            const Divider(color: Colors.grey, thickness: 0.2),

            // 2. POSTS FEED SECTION
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Post Header
                    ListTile(
                      leading: CircleAvatar(backgroundImage: NetworkImage(post['userImg'])),
                      title: Text(post['username'], style: const TextStyle(fontWeight: FontWeight.bold)),
                      trailing: const Icon(Icons.more_vert),
                    ),
                    // Post Image (Double Tap to Like)
                    GestureDetector(
                      onDoubleTap: () {
                        setState(() {
                          if (!post['isLiked']) {
                            post['isLiked'] = true;
                            post['likes']++;
                          }
                        });
                      },
                      child: Image.network(post['postImg'], width: double.infinity, height: 350, fit: BoxFit.cover),
                    ),
                    // Action Buttons (Like, Comment, Share, Save)
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            post['isLiked'] ? Icons.favorite : Icons.favorite_border,
                            color: post['isLiked'] ? Colors.red : Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              post['isLiked'] = !post['isLiked'];
                              post['isLiked'] ? post['likes']++ : post['likes']--;
                            });
                          },
                        ),
                        IconButton(icon: const Icon(Icons.mode_comment_outlined), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.send_outlined), onPressed: () {}),
                        const Spacer(),
                        IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
                      ],
                    ),
                    // Likes & Caption
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${post['likes']} likes', style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(text: '${post['username']} ', style: const TextStyle(fontWeight: FontWeight.bold)),
                                TextSpan(text: post['caption']),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
