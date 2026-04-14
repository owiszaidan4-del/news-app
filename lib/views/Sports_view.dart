import 'package:flutter/material.dart';
import 'package:news_app/catogray_list/listview_bloder.dart';

class SportsView extends StatelessWidget {
  SportsView({required this.catogry});
  final String catogry;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListViewBluder(catogry: catogry),
    );
  }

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
