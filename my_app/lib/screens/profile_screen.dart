import 'package:flutter/material.dart';
import 'package:my_app/api/api_service.dart';
import 'package:my_app/models/post.dart';
import 'package:my_app/widgets/profile_header.dart';
import 'package:my_app/widgets/post_grid.dart';

// ProfileScreen is a StatefulWidget because it needs to fetch and manage the list of posts for a specific user.
class ProfileScreen extends StatefulWidget {
  // For this version, we are hard-coding the username. In a real app, this would be dynamic.
  final String username;

  const ProfileScreen({super.key, this.username = 'Harry'});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<List<Post>> _userPosts;

  @override
  void initState() {
    super.initState();
    // We fetch all posts and then filter them to get only the posts by the current user.
    _userPosts = ApiService.getPosts().then((allPosts) {
      return allPosts.where((post) => post.username == widget.username).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.username), // The title of the page is the user's name.
      ),
      // We use a ListView to allow the whole profile page to scroll together.
      body: ListView(
        children: [
          // The header section of the profile.
          ProfileHeader(username: widget.username, postCount: 0), // Post count will be updated from the future.
          const Divider(),
          // The grid of posts.
          // We use a FutureBuilder to display the grid only after the posts have loaded.
          FutureBuilder<List<Post>>(
            future: _userPosts,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                // Pass the loaded posts to the PostGrid widget.
                return PostGrid(posts: snapshot.data!);
              } else if (snapshot.hasError) {
                return Center(child: Text('${snapshot.error}'));
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ],
      ),
    );
  }
}
