import 'package:flutter/material.dart';

import 'package:news_app/views/home_view.dart';

void main() {
  runApp(const news_app());
}

// ignore: camel_case_types
class news_app extends StatelessWidget {
  const news_app({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeView());
  }
}
