import 'package:flutter/material.dart';
import 'package:my_app/screens/home_screen.dart';

// The main() function is the entry point of every Flutter app.
// It tells Flutter to run the MyApp widget as the root of the app.
void main() {
  runApp(const MyApp());
}

// MyApp is the root widget of the application.
// It's a StatelessWidget because its own properties don't change over time.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // The build method describes how to display the widget.
  // It returns a MaterialApp, which is a standard starting point for Flutter apps.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // This title is used by the operating system to identify the app.
      title: 'Instagram Clone',
      
      // theme defines the visual appearance (colors, fonts, etc.) of the app.
      // We are creating an Instagram-like theme here.
      theme: ThemeData(
        // A white background color for the whole app, like Instagram.
        scaffoldBackgroundColor: Colors.white,
        // The primary color swatch used to generate other colors.
        primarySwatch: Colors.grey,
        // The main primary color of the app (often used in app bars).
        primaryColor: Colors.white,
        // Sets the overall brightness to light mode.
        brightness: Brightness.light,
        // Defines the default appearance of all AppBars in the app.
        appBarTheme: const AppBarTheme(
          // A subtle shadow below the app bar.
          elevation: 1,
          // A white background for the app bar.
          backgroundColor: Colors.white,
          // Black icons on the app bar (like the back arrow or action buttons).
          iconTheme: IconThemeData(color: Colors.black),
          // Default text style for titles in the app bar (not used since we use an image).
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Defines the color scheme for other parts of the UI.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink)
            .copyWith(background: Colors.white),
      ),
      
      // home specifies the first screen the user will see.
      // We are setting it to our HomeScreen, which contains the bottom navigation bar.
      home: const HomeScreen(),

      // This removes the small "Debug" banner from the top-right corner.
      debugShowCheckedModeBanner: false,
    );
  }
}
