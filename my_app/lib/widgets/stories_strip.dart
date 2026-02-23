import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

// StoriesStrip is a StatelessWidget because its content is static and doesn't change over time.
// Its only job is to display a hard-coded list of stories.
class StoriesStrip extends StatelessWidget {
  const StoriesStrip({super.key});

  // _stories is a hard-coded list of maps, with each map representing a single story.
  // In a real app, this data would come from an API.
  final List<Map<String, String>> _stories = const [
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
    // A SizedBox is used to give the horizontal list a specific height.
    return SizedBox(
      height: 130,
      // ListView.builder is used to create a scrollable list.
      // We set the scrollDirection to horizontal.
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _stories.length,
        // The itemBuilder is a function that gets called for each item in the list.
        itemBuilder: (context, index) {
          final story = _stories[index];
          // Each story item is built here.
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                // This Container creates the colorful gradient border around the avatar.
                Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFEDA75), // Yellow
                        Color(0xFFFA7E1E), // Orange
                        Color(0xFFD62976), // Pink
                        Color(0xFF962FBF), // Purple
                      ],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                  // The outer CircleAvatar acts as padding for the border.
                  child: CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.white,
                    // The inner CircleAvatar displays the user's profile picture.
                    child: CircleAvatar(
                      radius: 35,
                      backgroundImage:
                          CachedNetworkImageProvider(story['avatarUrl']!),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(story['username']!),
              ],
            ),
          );
        },
      ),
    );
  }
}
