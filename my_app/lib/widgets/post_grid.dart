import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_app/models/post.dart';

// This widget displays a list of posts in a grid format, suitable for a profile page.
class PostGrid extends StatelessWidget {
  final List<Post> posts;

  const PostGrid({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    // GridView.builder is an efficient way to create a grid of items.
    return GridView.builder(
      // We use `NeverScrollableScrollPhysics` and `shrinkWrap: true` because the parent
      // `ListView` in `profile_screen.dart` is already handling the scrolling.
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      
      // `gridDelegate` defines the layout of the grid.
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 columns, like Instagram.
        crossAxisSpacing: 2, // Spacing between columns.
        mainAxisSpacing: 2, // Spacing between rows.
      ),
      
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        // Each grid item is a simple container with the post's image or a video icon.
        return Container(
          color: Colors.grey[300], // A placeholder color.
          child: post.imageUrl != null
              // If it's an image post, display the image.
              ? CachedNetworkImage(
                  imageUrl: post.imageUrl!,
                  fit: BoxFit.cover, // Cover the entire grid cell.
                )
              // If it's a video post, display a video icon.
              : const Icon(Icons.play_circle_outline, color: Colors.white, size: 50),
        );
      },
    );
  }
}
