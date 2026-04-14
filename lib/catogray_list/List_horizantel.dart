import 'package:flutter/material.dart';
import 'package:news_app/catogray_list/catogry_card.dart';
import 'package:news_app/catogray_list/catogry_fetch.dart';
import 'package:news_app/serves/catogrys_Q.dart';
import 'package:news_app/views/Sports_view.dart';

// ignore: must_be_immutable
class horizantelList extends StatelessWidget {
  CatogrysQ tayp_news = CatogrysQ();

  horizantelList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 160,
        child: ListView.builder(
          itemCount: 4,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SportsView(catogry: 'general');
                        },
                      ),
                    );
                  },

                  child: CatogryCard(
                    img: AssetImage("assets/general.avif"),
                    title: "General",
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SportsView(catogry: 'sports');
                        },
                      ),
                    );
                  },

                  child: CatogryCard(
                    img: AssetImage("assets/sports.avif"),
                    title: "Sports",
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SportsView(catogry: 'business');
                        },
                      ),
                    );
                  },

                  child: CatogryCard(
                    img: AssetImage("assets/business.avif"),
                    title: "busnis",
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SportsView(catogry: 'science');
                        },
                      ),
                    );
                  },
                  child: CatogryCard(
                    img: AssetImage("assets/science.avif"),
                    title: "Science",
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
