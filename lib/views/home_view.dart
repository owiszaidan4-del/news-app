import 'package:flutter/material.dart';

import 'package:news_app/catogray_list/listview_bloder.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Appbar,
      body: ListViewBluder(catogry: "general"),
    );
  }

  // ignore: non_constant_identifier_names
  get Appbar {
    return AppBar(
      title: Center(
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "News",
                style: TextStyle(color: Colors.black, fontSize: 25),
              ),
              TextSpan(
                text: "Cloud",
                style: TextStyle(color: Colors.yellow, fontSize: 25),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
