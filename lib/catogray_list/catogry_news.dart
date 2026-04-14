import 'package:flutter/material.dart';
import 'package:news_app/catogray_list/catogry_fetch.dart';

// ignore: must_be_immutable
class CatogryNews extends StatelessWidget {
  CatogryNews({super.key, required this.art});

  CatogryFetch art;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        art.img != null && !art.img!.contains("failed")
            ? Image.network(art.img!)
            : Image(image: AssetImage("assets/noImage.png")),
        Text(
          maxLines: 2,
          art.title,

          style: TextStyle(fontSize: 24),
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          maxLines: 2,
          art.descreption ?? "",

          style: TextStyle(color: Colors.grey, fontSize: 24),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
