import 'dart:developer';

import 'package:dio/dio.dart';

import 'package:news_app/catogray_list/catogry_fetch.dart';

class Newsfetch {
  final dio = Dio();

  getnews({required String catogry}) async {
    try {
      var getnews = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&apiKey=a1661dd9d08a4c9fb35deec55d2f6411&category=$catogry",
      );
      Map<String, dynamic> mapall = getnews.data;
      List<dynamic> articals = mapall["articles"];

      List<CatogryFetch> artobj = [];
      for (var singleArt in articals) {
        CatogryFetch model = CatogryFetch(
          title: singleArt["title"],
          img: singleArt["urlToImage"],
          descreption: singleArt["description"],
        );
        artobj.add(model);
      }
      return artobj;
    } catch (e) {
      log('error in API : $e');
      return;
    }
  }
}
