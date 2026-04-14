import 'package:flutter/material.dart';
import 'package:news_app/catogray_list/catogry_card.dart';

class ListScroll extends StatelessWidget {
  const ListScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,

      child: Row(
        children: [
          CatogryCard(img: AssetImage("assets/business.avif"), title: "Sport"),
          CatogryCard(img: AssetImage("assets/business.avif"), title: "busnis"),
          CatogryCard(
            img: AssetImage("assets/business.avif"),
            title: "General",
          ),
          CatogryCard(
            img: AssetImage("assets/business.avif"),
            title: "news paper",
          ),
        ],
      ),
    );
  }
}
