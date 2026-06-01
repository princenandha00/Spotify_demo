import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';
import 'package:spotify_app/common/widgets/basic_appbar.dart';
import 'package:spotify_app/core/configs/assets/app_images.dart';
import 'package:spotify_app/core/configs/assets/app_vectors.dart';
import 'package:spotify_app/core/configs/themes/app_colors.dart';
import 'package:spotify_app/presentation/home/widgets/news_songs.dart';
import 'package:spotify_app/presentation/home/widgets/play_list.dart';
import 'package:spotify_app/presentation/profile/pages/profile_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: SingleChildScrollView(
            child: Column(
              children: [
                homecard(),
                tabs(),
                SizedBox(
                  height: 260,
                  child: TabBarView(
                    children: [
                      NewSongs(),
                      Container(),
                      Container(),
                      Container(),
                    ],
                    controller: tabController,
                  ),
                ),
                SizedBox(height: 40),
                PlayList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget homecard() {
    return Container(
      height: 235,
      child: Stack(
        children: [
          BasicAppbar(
            title: SvgPicture.asset(AppVectors.logo, height: 33),
            changeIcon: true,
            action: IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_vert),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Positioned(
              top: 300,
              child: Image.asset(AppImages.songSugetionBox),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Positioned(
              top: 70,
              child: Image.asset(AppImages.homeArtist),
            ),
          ),
        ],
      ),
    );
  }

  Widget tabs() {
    return TabBar(
      isScrollable: true,
      indicatorColor: AppColors.primary,
      controller: tabController,
      labelColor: context.isDarkMode ? Colors.white : Colors.black,
      unselectedLabelColor: context.isDarkMode
          ? Color(0xFFBEBEBE)
          : Color(0XFF616161),
      tabAlignment: TabAlignment.start,
      dividerColor: Colors.transparent,
      padding: EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      tabs: [
        Text(
          'News',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          'Videos',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          'Artists',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          'Podcasts',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
