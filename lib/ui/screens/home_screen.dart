import 'package:flutter/material.dart';
import 'package:scale_up_task/ui/widgets/app_header.dart';
import 'package:scale_up_task/ui/widgets/category_chips.dart';
import 'package:scale_up_task/ui/widgets/filter_bar.dart';
import 'package:scale_up_task/ui/widgets/recommend_movie_list.dart';
import 'package:scale_up_task/ui/widgets/section_title.dart';
import 'package:scale_up_task/ui/widgets/trending_movie_list.dart';
import 'package:scale_up_task/ui/widgets/video_thumbnail_screen.dart';

class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});
  // HomeScreenController homeScreenController = Get.put(HomeScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff11161F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppHeader(userName: "Salman",),
                FilterBar(),
                SizedBox(height: 24),
            
                // Categories
                SectionTitle(title: "Categories",),
                SizedBox(height: 16),
                SizedBox(
                  height: 40,
                  width: double.infinity,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categoryChipList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: CategoryChip(label: categoryChipList[index]),
                      );
                    },
                  ),
                ),
            
                SizedBox(height: 24),
            
                // Movie banner
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage('assets/images/uncharted.png'),
                      // Replace with your image asset
                      fit: BoxFit.cover,
                    ),
                  ),
                  width: double.infinity,
                  height: 200,
                ),
                SizedBox(height: 24),
                SectionTitle(title: "Trending Movies"),
                SizedBox(height: 16),
                TrendingMovieList(),
                SizedBox(height: 24),
                SectionTitle(title: "Continue Watching"),
                SizedBox(height: 16),
                VideoThumbnailSection(),
                SizedBox(height: 24),

                SectionTitle(title: "Recommended for you"),
                SizedBox(height: 16),
                RecommendMovieList(),

            
              ],
            ),
          ),
        ),
      ),
    );
  }
}




