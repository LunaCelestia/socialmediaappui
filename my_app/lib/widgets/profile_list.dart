import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_app/screens/profile_detail_screen.dart';

// This widget displays a list of profiles that the user can tap on.
class ProfileList extends StatelessWidget {
  const ProfileList({super.key});

  // This is a hard-coded list of profiles for UI purposes.
  // We've updated it to match the Harry Potter theme.
  final List<Map<String, String>> _profiles = const [
    {'username': 'Harry', 'avatarUrl': 'https://i.pravatar.cc/150?u=harry'},
    {'username': 'Hermione', 'avatarUrl': 'https://i.pravatar.cc/150?u=hermione'},
    {'username': 'Ron', 'avatarUrl': 'https://i.pravatar.cc/150?u=ron'},
    {'username': 'Dumbledore', 'avatarUrl': 'https://i.pravatar.cc/150?u=dumbledore'},
    {'username': 'Snape', 'avatarUrl': 'https://i.pravatar.cc/150?u=snape'},
    {'username': 'Voldemort', 'avatarUrl': 'https://i.pravatar.cc/150?u=voldemort'},
    {'username': 'Luna', 'avatarUrl': 'https://i.pravatar.cc/150?u=luna'},
  ];

  @override
  Widget build(BuildContext context) {
    // A ListView.builder is an efficient way to create a scrollable list.
    // It only builds the items that are currently visible on screen.
    return ListView.builder(
      itemCount: _profiles.length,
      itemBuilder: (context, index) {
        final profile = _profiles[index];
        // ListTile is a standard, pre-formatted row widget.
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: CachedNetworkImageProvider(profile['avatarUrl']!),
          ),
          title: Text(profile['username']!),
          // When the user taps on a profile...
          onTap: () {
            // Navigator.push is used to move to a new screen.
            Navigator.push(
              context,
              MaterialPageRoute(
                // We navigate to the ProfileDetailScreen, passing the selected profile data.
                builder: (context) => ProfileDetailScreen(profile: profile),
              ),
            );
          },
        );
      },
    );
  }
}
