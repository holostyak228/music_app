import 'package:flutter/material.dart';
import 'package:music_app2/screens/home_screen.dart';

void main() {
  runApp(MusicApp());
}

class MusicApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Wave Music",
      theme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}