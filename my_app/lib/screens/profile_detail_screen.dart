import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_app/api/api_service.dart';
import 'package:my_app/models/post.dart';
import 'package:my_app/widgets/post_grid.dart';
import 'package:my_app/widgets/profile_header.dart';

// This screen is now a StatefulWidget because it needs to fetch and manage its own data (the user's posts).
class ProfileDetailScreen extends StatefulWidget {
  // It still receives the basic profile info from the screen that navigated to it.
  final Map<String, String> profile;

  const ProfileDetailScreen({super.key, required this.profile});

  @override
  State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
}

class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
  late Future<List<Post>> _userPosts;

  @override
  void initState() {
    super.initState();
    // Get the username from the profile map that was passed to this widget.
    final username = widget.profile['username']!;

    // Fetch all posts, then filter them to get only the posts by this specific user.
    _userPosts = ApiService.getPosts().then((allPosts) {
      return allPosts.where((post) => post.username == username).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final username = widget.profile['username']!;

    return Scaffold(
      appBar: AppBar(
        // The title is the user's name.
        title: Text(username),
      ),
      // The body is a ListView to allow all content to scroll together.
      body: FutureBuilder<List<Post>>(
        future: _userPosts,
        builder: (context, snapshot) {
          // While waiting for posts, we can show a basic header with a loading indicator.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return ListView(
              children: [
                ProfileHeader(username: username, postCount: 0),
                const Center(child: CircularProgressIndicator()),
              ],
            );
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // Once the posts have loaded successfully.
          final posts = snapshot.data!;
          return ListView(
            children: [
              // Show the header with the correct post count.
              ProfileHeader(username: username, postCount: posts.length),
              const Divider(),
              // Show the grid of posts.
              PostGrid(posts: posts),
            ],
          );
        },
      ),
    );
  }
}
