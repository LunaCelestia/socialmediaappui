import 'package:flutter/material.dart';
import 'package:my_app/api/api_service.dart';
import 'package:my_app/models/post.dart';
import 'package:my_app/widgets/post_card.dart';
import 'package:my_app/widgets/stories_strip.dart';

// FeedScreen is a StatefulWidget because it manages a piece of state that changes:
// the future that holds our list of posts.
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  // _posts is a Future that will eventually contain our list of Post objects.
  // We use `late` because we will initialize it in initState().
  late Future<List<Post>> _posts;

  // initState() is a lifecycle method called once when the widget is first created.
  // It's the perfect place to make our initial API call.
  @override
  void initState() {
    super.initState();
    // We call the getPosts() method from our ApiService to fetch the data.
    // The result (a Future) is stored in our _posts variable.
    _posts = ApiService.getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar is the top bar of the screen.
      appBar: AppBar(
        // The title is set to the Instagram logo image.
        title: Image.asset(
          'assets/images/instagram_logo.png',
          height: 40, 
        ),
        // actions are the widgets (usually icons) displayed on the right side of the AppBar.
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined),
            onPressed: () { /* UI Only: No function */ },
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () { /* UI Only: No function */ },
          ),
          IconButton(
            icon: const Icon(Icons.send_outlined),
            onPressed: () { /* UI Only: No function */ },
          ),
        ],
      ),
      // The body of the Scaffold is a FutureBuilder.
      // This is a powerful widget that builds itself based on the latest snapshot of a Future.
      body: FutureBuilder<List<Post>>(
        // We provide the Future that we want to listen to.
        future: _posts,
        // The builder function is called every time the state of the Future changes.
        // `snapshot` contains the current state and data (or error).
        builder: (context, snapshot) {
          // snapshot.hasData is true when the Future has completed successfully.
          if (snapshot.hasData) {
            final posts = snapshot.data!;
            // We return a ListView, which is a scrollable list of widgets.
            return ListView(
              children: [
                const StoriesStrip(), // The first item is the stories strip.
                const Divider(),      // A thin line to separate stories from posts.
                // The `...` is the spread operator. It takes all the widgets generated
                // by the .map() function and inserts them into the list.
                ...posts.map((post) => PostCard(post: post)).toList(),
              ],
            );
          } else if (snapshot.hasError) {
            // snapshot.hasError is true if the Future fails (e.g., a network error).
            return Center(
              child: Text('${snapshot.error}'), // Display the error message.
            );
          }
          // By default, while waiting for the data, we show a loading spinner.
          // This is what the user sees when the app is fetching posts.
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
