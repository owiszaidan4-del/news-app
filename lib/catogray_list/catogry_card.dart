import 'package:flutter/material.dart';
import 'package:news_app/serves/catogrys_Q.dart';

// ignore: must_be_immutable
class CatogryCard extends StatelessWidget {
  CatogryCard({super.key, required this.img, required this.title});
  AssetImage img;
  String title;
  CatogrysQ cat = CatogrysQ();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      width: 200,
      height: 130,

      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        image: DecorationImage(image: img, fit: BoxFit.fill),
      ),
      child: Center(
        child: Text(title, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
