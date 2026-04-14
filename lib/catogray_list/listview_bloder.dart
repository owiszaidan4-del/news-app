import 'package:flutter/material.dart';
import 'package:news_app/catogray_list/List_horizantel.dart';
import 'package:news_app/catogray_list/catogry_fetch.dart';
import 'package:news_app/catogray_list/catogry_news.dart';
import 'package:news_app/serves/newsFetch.dart';

@override
class ListViewBluder extends StatefulWidget {
  ListViewBluder({super.key, required this.catogry});
  String catogry;
  @override
  State<ListViewBluder> createState() => _ListViewBluderState();
}

class _ListViewBluderState extends State<ListViewBluder> {
  List<CatogryFetch> artecals = [];
  @override
  void initState() {
    super.initState();

    awaitart();
  }

  Future<void> awaitart() async {
    print(widget.catogry);
    artecals = await Newsfetch().getnews(catogry: widget.catogry);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return indecator();
  }

  Widget indecator() {
    if (artecals.isEmpty) {
      print("opsssss");
      return Center(child: CircularProgressIndicator());
    } else {
      return CustomScrollView(
        slivers: [
          horizantelList(),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemCount: artecals.length,
                  itemBuilder: (context, index) {
                    return CatogryNews(art: artecals[index]);
                  },
                ),
              );
            }),
          ),
        ],
      );
    }
  }
}
