import 'package:flutter/material.dart';

// The Post class is a "model". Its only job is to define the structure of a single post.
// This helps us work with post data in a structured and type-safe way throughout the app.
class Post {
  final String username;
  final String? content;
  final String? imageUrl;
  final String? videoUrl;
  final int likes;
  final int comments;

  // The constructor for creating a Post object.
  Post({
    required this.username,
    this.content,
    this.imageUrl,
    this.videoUrl,
    required this.likes,
    required this.comments,
  });

  // This is a "factory constructor". It's a special constructor for creating an object
  // from a different format - in this case, a JSON map.
  // This is the bridge between the raw text data from the API and our structured Post object.
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      // It looks for the key 'username' in the JSON and assigns its value to the username property.
      username: json['username'],
      content: json['content'],
      imageUrl: json['imageUrl'],
      videoUrl: json['videoUrl'],
      likes: json['likes'],
      comments: json['comments'],
    );
  }
}
