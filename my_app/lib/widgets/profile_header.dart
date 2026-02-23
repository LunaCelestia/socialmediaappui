import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

// This widget is the header for the user profile screen.
// It's a StatelessWidget because its content is passed in and doesn't change internally.
class ProfileHeader extends StatelessWidget {
  final String username;
  final int postCount;

  // In a real app, these would come from an API.
  final int followerCount = 237;
  final int followingCount = 189;
  final String bio = 'Wizard, Gryffindor, Seeker. I open at the close.';

  const ProfileHeader({
    super.key,
    required this.username,
    required this.postCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Profile Picture
              CircleAvatar(
                radius: 45,
                backgroundImage: CachedNetworkImageProvider(
                  'https://i.pravatar.cc/150?u=$username',
                ),
              ),
              const SizedBox(width: 20),
              // Stats (Posts, Followers, Following)
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatColumn('Posts', postCount.toString()),
                    _buildStatColumn('Followers', followerCount.toString()),
                    _buildStatColumn('Following', followingCount.toString()),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          // User's Name and Bio
          Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4.0),
          Text(bio),
        ],
      ),
    );
  }

  // Helper method to build a single stat column (e.g., "Posts" and its number).
  // This avoids code repetition.
  Widget _buildStatColumn(String label, String count) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(count, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
