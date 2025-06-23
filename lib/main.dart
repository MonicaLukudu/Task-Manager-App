import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/home.dart';
import 'package:flutter_application_1/constants/colors.dart'; // Import your colors
 
void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hide the debug banner
      title: 'ToDo App', // App title
      theme: ThemeData( // Define the Light Theme
        scaffoldBackgroundColor: tdBGcolor, // Background color for light mode
        appBarTheme: const AppBarTheme(
          backgroundColor: tdBGcolor, // AppBar background in light mode
          foregroundColor: tdBlack, // AppBar text/icon color in light mode
        ),
        iconTheme: const IconThemeData(
          color: tdBlack, // Default icon color for light mode
        ),
        textTheme: const TextTheme( // Default text styles for light mode
          bodyLarge: TextStyle(color: tdBlack),
          bodyMedium: TextStyle(color: tdBlack),
        ),
        cardColor: Colors.white, // Background color for task containers and input fields
      ),
      home: const Home(), // Set Home as the initial screen
    );
  }
}
