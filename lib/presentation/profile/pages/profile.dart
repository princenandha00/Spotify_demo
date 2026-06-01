import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';
import 'package:spotify_app/common/widgets/basic_appbar.dart';
import 'package:spotify_app/common/widgets/mainButton.dart';
import 'package:spotify_app/core/configs/themes/app_colors.dart';
import 'package:spotify_app/core/constants/app_urls.dart';
import 'package:spotify_app/presentation/Auth/pages/signup_Or_signin.dart';

import 'package:spotify_app/presentation/profile/block/profile_cubit.dart';
import 'package:spotify_app/presentation/profile/widgets/Publicsongs.dart';
import 'package:spotify_app/presentation/profile/widgets/albums.dart';


class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(
        title: Text(
          'Profile',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        action: TextButton(onPressed: () async {await FirebaseAuth.instance.signOut();
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => SignupOrSignin(),
          ),
              (route) => false,
        );}, child: Icon(Icons.logout, color: context.isDarkMode
            ?
             Color(0xFFFFFFFF) : Color(0xFF2C2B2B))),
        backgroundColor: context.isDarkMode
            ? Color(0xFF2C2B2B)
            : Color(0xFFFFFFFF),
      ),
      body: Column(

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _profileInfo(context),

            Padding(
              padding: const EdgeInsets.only(left: 20,top: 20),
              child: Text('Albums',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
            ),
            SizedBox(height: 17,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Albums(),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: PublicSongs(),
              ),
            ),
          ]),
    );
  }

  Widget _profileInfo(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      ProfileCubit()
        ..getUser(),

      child: Container(
        height: 220,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(70),
            bottomRight: Radius.circular(70),
          ),
          color: context.isDarkMode
              ? Color(0xFF2C2B2B)
              : Color(0xFFFFFFFF),
        ),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return Container(
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              );
            }
            if (state is ProfileLoaded) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: NetworkImage(
                          state.userEntity.imageUrl ?? AppUrls.defaultImage,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 11,),
                  Text(state.userEntity.email!),
                  SizedBox(height: 8,),
                  Text(state.userEntity.name!, style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 20),),
                  SizedBox(height: 50,)

                ],
              );
            }
            if (state is ProfileFailure) {
              return const Text('Please try again');
            }
            return Container();
          },
        ),
      ),
    );
  }}