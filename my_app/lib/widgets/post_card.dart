import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_app/models/post.dart';
import 'package:my_app/widgets/video_post.dart';

// PostCard is now a StatelessWidget again. It has no internal state to manage,
// as all the buttons are disabled. It simply displays the data it is given.
class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====== 1. Post Header ======
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: CachedNetworkImageProvider(
                    'https://i.pravatar.cc/150?u=${post.username}',
                  ),
                ),
                const SizedBox(width: 8.0),
                Expanded(
                  child: Text(
                    post.username,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: null, // <-- NO FUNCTION
                ),
              ],
            ),
          ),

          // ====== 2. Post Image or Video (IMAGE BUG FIXED) ======
          // The widget has been changed to Image.network to fix the bug where images were not appearing.
          if (post.imageUrl != null)
            Image.network(
              post.imageUrl!,
              // Show a loading spinner while the image is downloading.
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
              // Show an error icon if the image fails to load.
              errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                return const Center(child: Icon(Icons.error));
              },
            ),
          
          if (post.videoUrl != null) 
            VideoPost(videoUrl: post.videoUrl!),

          // ====== 3. Action Buttons (NOW WITH NO FUNCTION) ======
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // The onPressed callback is set to null. This visually disables the button
                    // and makes it un-tappable, perfectly demonstrating "no function".
                    IconButton(
                      icon: const Icon(Icons.favorite_border),
                      onPressed: null, // <-- NO FUNCTION
                    ),
                    IconButton(
                      icon: const Icon(Icons.chat_bubble_outline),
                      onPressed: null, // <-- NO FUNCTION
                    ),
                    IconButton(
                      icon: const Icon(Icons.send_outlined),
                      onPressed: null, // <-- NO FUNCTION
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark_border),
                  onPressed: null, // <-- NO FUNCTION
                ),
              ],
            ),
          ),
          // ====== 4. Likes and Caption ======
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // The like count is now just the static starting text from the API.
                Text(
                  '${post.likes} likes',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4.0),
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      TextSpan(
                        text: '${post.username} ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: post.content),
                    ],
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'View all ${post.comments} comments',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
