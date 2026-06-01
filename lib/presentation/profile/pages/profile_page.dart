import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/widgets/basic_appbar.dart';
import 'package:spotify_app/core/constants/app_urls.dart';
import 'package:spotify_app/presentation/profile/block/favorite_songs_cubit.dart';
import 'package:spotify_app/presentation/profile/block/profile_cubit.dart';
import 'package:spotify_app/presentation/song_player/pages/song_player.dart';

import '../../../common/widgets/favorite_button.dart';

class FavoriteSongPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BasicAppbar(
        action: TextButton(onPressed: () {}, child: Icon(Icons.more_vert)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _profileInfo(context),
              SizedBox(height: 30,),
              _favoriteSongs(),
            ]),
      ),
    );
  }

  Widget _profileInfo(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      child: BlocBuilder<FavoriteSongsCubit, FavoriteSongsState>(
        builder: (context, state) {

          if (state is FavoriteSongsLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is FavoriteSongsLoaded) {

            String imageUrl = state.favoriteSongs.isNotEmpty
                ? state.favoriteSongs[0].imageUrl
                : AppUrls.defaultImage;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Container(
                  height: 300,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(70),
                      bottomRight: Radius.circular(70),
                    ),
                    color: Color(0xFF2C2B2B),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),),
                ),
              ],
            );
          }

          if (state is FavoriteSongsFailure) {
            return Center(
              child: Text('Please Try Again'),
            );
          }

          return Container();
        },
      ),
    );
  }

  Widget _favoriteSongs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text('FAVORITE SONG',style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),),

          BlocBuilder<FavoriteSongsCubit,FavoriteSongsState>
            (builder: (context,state) {
            if (state is FavoriteSongsLoading) {
              return CircularProgressIndicator();
            }
            if (state is FavoriteSongsLoaded){
              if (state.favoriteSongs.isEmpty) {
              return SizedBox.shrink();
            }
               return ListView.separated(
                  shrinkWrap: true,
                   padding: EdgeInsets.symmetric(vertical: 20),
                   itemBuilder: (context,index){
                      return GestureDetector(
                        onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>SongPlayerPage(songEntity: state.favoriteSongs[index])));},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 58,
                                  width: 59,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      image: DecorationImage(image: NetworkImage(state.favoriteSongs[index].imageUrl),fit: BoxFit.cover)
                                  ),
                                ),

                                SizedBox(width: 23),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.favoriteSongs[index].title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      state.favoriteSongs[index].artist,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),


                              ],
                            ),
                            Row(
                              children: [
                                Text(state.favoriteSongs[index].duration.toString().replaceAll('.', ':')),
                                SizedBox(width: 30),
                                FavoriteButton(songEntity: state.favoriteSongs[index],
                                key : UniqueKey(),
                                function: (){
                                  context.read<FavoriteSongsCubit>().removesong(index);
                                },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context,index) => const SizedBox(height: 20,),
                    itemCount:state.favoriteSongs.length);
              }
            if(state is FavoriteSongsFailure){
              return Text('Please Try Again.');
            }
            return Container();
            }

          )
        ],),
    );
  }
}
