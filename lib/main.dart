import 'package:flutter/material.dart';
import 'package:music_player/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        iconTheme: const IconThemeData(
          color: Colors.white,     // <-- সব IconButton-এর icon color
          size: 40,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,      // AppBar background
          foregroundColor: Colors.white,     // <-- AppBar text + icon color
          titleTextStyle: TextStyle(
            color: Colors.white,             // <-- Title text color
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          bodySmall: TextStyle(color: Colors.grey),

        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),


      ),
      home: const MusicApp(),
    );
  }
}

