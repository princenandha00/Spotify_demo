import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';
import 'package:spotify_app/core/configs/themes/app_colors.dart';

import 'package:spotify_app/presentation/home/pages/homepage.dart';
import 'package:spotify_app/presentation/profile/pages/profile.dart';

import '../../profile/pages/profile_page.dart';
import '../bloc/bottom_nav_cubit.dart';

class BottomNavBar extends StatelessWidget {

  BottomNavBar({super.key});

  final List<Widget> pages = [

    HomePage(),

    const Center(
      child: Text('Search Page'),
    ),

    FavoriteSongPage(),

    ProfilePage(),

  ];

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<BottomNavCubit, BottomNavState>(

      builder: (context, state) {

        int currentIndex = 0;

        if (state is BottomNavChanged) {

          currentIndex = state.index;
        }

        return Scaffold(

          body: IndexedStack(

            index: currentIndex,

            children: pages,
          ),

          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: context.isDarkMode
                ? Color(0xFF2C2B2B)
                : Color(0xFFFFFFFF),
            selectedItemColor: AppColors.primary,
            unselectedItemColor: context.isDarkMode ? Color(0XFF565656):Color(0XFFB4B4B4),
            showSelectedLabels: false,
            showUnselectedLabels: false,
            currentIndex: currentIndex,
            type: BottomNavigationBarType.fixed,

            onTap: (index) {

              context
                  .read<BottomNavCubit>()
                  .changeTab(index);
            },

            items: const [

              BottomNavigationBarItem(

                icon: Icon(Icons.home_filled),

                label: 'Home',
              ),

              BottomNavigationBarItem(

                icon: Icon(Icons.search),

                label: 'Search',
              ),

              BottomNavigationBarItem(

                icon: Icon(Icons.favorite,),

                label: 'Favorite',
              ),

              BottomNavigationBarItem(

                icon: Icon(Icons.person),

                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}