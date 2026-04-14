import 'package:news_app/catogray_list/catogry_fetch.dart';

class CatogrysQ {
  final List<String> typeCategry = ["sports", "business", "science"];
  List<CatogryFetch> artecals = [];
  String catogry = "general";

  void getsport() {
    catogry = "sports";
  }
}
