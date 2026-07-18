import 'package:flutter/material.dart';
import 'package:widget_slide3/chatscreen.dart';
import 'package:widget_slide3/gridproduct.dart';
import 'package:widget_slide3/dismissible.dart';
import 'package:widget_slide3/story.dart';
import 'package:widget_slide3/faq.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: ChatScreen(),
      // home: ProductGridScreen(),
      // home: DismissibleScreen(),
      // home: StoryScreen(),
      home: FaqScreen(),
    );
  }
}