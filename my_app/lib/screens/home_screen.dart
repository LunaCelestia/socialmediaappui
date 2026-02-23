import 'package:flutter/material.dart';
import 'package:my_app/screens/feed_screen.dart';
import 'package:my_app/widgets/placeholder_widget.dart';
import 'package:my_app/screens/profile_screen.dart';

// HomeScreen is a StatefulWidget because its state (the selected tab) needs to change.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // _currentIndex holds the index of the currently selected tab in the navigation bar.
  // It starts at 0, which corresponds to the Home/Feed screen.
  int _currentIndex = 0;

  // _screens is a list of all the main pages (widgets) in our app.
  // The order of widgets in this list matches the order of icons in the bottom navigation bar.
  final List<Widget> _screens = [
    const FeedScreen(), // Index 0
    const PlaceholderScreen(title: 'Search'), // Index 1
    const PlaceholderScreen(title: 'Reels'), // Index 2
    const PlaceholderScreen(title: 'Shop'), // Index 3
    const ProfileScreen(), // Index 4
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic structure of a visual screen.
    return Scaffold(
      // The body of the scaffold displays the currently selected screen.
      // It uses _currentIndex to get the correct widget from the _screens list.
      body: _screens[_currentIndex],

      // bottomNavigationBar is the bar at the bottom of the screen.
      bottomNavigationBar: BottomNavigationBar(
        // currentIndex tells the navigation bar which item is currently active.
        currentIndex: _currentIndex,
        
        // onTap is called when a user taps on a navigation item.
        // It provides the index of the tapped item.
        onTap: (index) => setState(() {
          // setState is a crucial Flutter method. It tells the framework that the state
          // has changed and that the widget needs to be rebuilt to reflect the change.
          // Here, we update _currentIndex to the newly tapped index.
          _currentIndex = index;
        }),
        
        // type: BottomNavigationBarType.fixed ensures that the background is always visible
        // and the items don't slide around.
        type: BottomNavigationBarType.fixed,
        
        // These two properties hide the text labels below the icons, just like Instagram.
        showSelectedLabels: false,
        showUnselectedLabels: false,
        
        // Defines the color for both selected and unselected icons.
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,

        // items is the list of navigation buttons (icons) to display.
        items: [
          // Each BottomNavigationBarItem represents one tab.
          BottomNavigationBarItem(
            // This is a clever trick to show a different icon based on whether it's selected.
            // If _currentIndex is 0, it shows the filled 'home' icon, otherwise it shows the outlined version.
            icon: Icon(_currentIndex == 0 ? Icons.home : Icons.home_outlined),
            label: 'Home', // Label is required but not shown.
          ),
          BottomNavigationBarItem(
            icon: Icon(_currentIndex == 1 ? Icons.search : Icons.search_outlined),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(_currentIndex == 2
                ? Icons.ondemand_video
                : Icons.ondemand_video_outlined),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Icon(_currentIndex == 3
                ? Icons.shopping_bag
                : Icons.shopping_bag_outlined),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(_currentIndex == 4 ? Icons.person : Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
