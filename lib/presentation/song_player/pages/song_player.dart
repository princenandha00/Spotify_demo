import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';
import 'package:spotify_app/common/widgets/basic_appbar.dart';
import 'package:spotify_app/core/configs/themes/app_colors.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/presentation/home/bloc/song_player/song_player_cubit.dart';

import '../../../common/widgets/favorite_button.dart';

class SongPlayerPage extends StatelessWidget {
  final SongEntity songEntity;
  const SongPlayerPage({required this.songEntity, super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(
        title: Text(
          'Now Playing',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        action: IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
      ),
      body: BlocProvider(
        create: (_) => SongPlayerCubit()..loadSong(songEntity.songUrl!),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                songCover(context),
                SizedBox(height: 17),
                songDetails(context),
                SizedBox(height: 52),
                songPlayer(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget songCover(BuildContext context) {
    return Center(
      child: Container(
        height: 370,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          image: DecorationImage(
            image: NetworkImage(songEntity.imageUrl!),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget songDetails(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              songEntity.title!,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text(
              songEntity.artist!,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
            ),
          ],
        ),
        FavoriteButton(songEntity: songEntity),
      ],
    );
  }

  Widget songPlayer(BuildContext context) {
    return BlocBuilder<SongPlayerCubit, SongPlayerState>(
      builder: (context, state) {
        if (state is SongPlayerLoading) {
          return CircularProgressIndicator();
        }
        if (state is SongPlayerLoaded) {
          return Column(
            children: [
              Slider(
                value: context
                    .read<SongPlayerCubit>()
                    .songPosition
                    .inSeconds
                    .toDouble(),
                min: 0,
                max: context
                    .read<SongPlayerCubit>()
                    .songDuration
                    .inSeconds
                    .toDouble(),
                onChanged: (value) {},
                activeColor: Colors.white,
                inactiveColor: Colors.white24,
                thumbColor: Colors.white,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    formatDuration(
                      context.read<SongPlayerCubit>().songPosition,
                    ),
                  ),
                  Text(
                    formatDuration(
                      context.read<SongPlayerCubit>().songDuration,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 74),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      CupertinoIcons.repeat,
                      color: context.isDarkMode
                          ? Color(0XFF6D6D6D)
                          : Color(0xFF7E7E7E),size: 24,
                    ),
                  ),
                  SizedBox(width: 25,),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.skip_previous_rounded,
                      color: context.isDarkMode
                          ? Color(0XFFA7A7A7)
                          : Color(0xFF363636),size: 32,
                    ),
                  ),
                  SizedBox(width: 16,),

                  GestureDetector(
                    onTap: () {
                      context.read<SongPlayerCubit>().playOrPauseSong();
                    },
                    child: Container(
                      width: 72,
                      height: 72,
                      child: Icon(
                        context.read<SongPlayerCubit>().audioPlayer.playing
                            ? Icons.pause
                            : Icons.play_arrow,
                        size: 28,
                      ),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  SizedBox(width: 16,),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.skip_next_rounded,
                      color: context.isDarkMode
                          ? Color(0XFFA7A7A7)
                          : Color(0xFF363636),size: 32,
                    ),
                  ),
                  SizedBox(width: 25,),

                  IconButton(
                    onPressed: () {},
                    icon: Icon( CupertinoIcons.shuffle,
                      color: context.isDarkMode
                          ? Color(0XFF6D6D6D)
                          : Color(0xFF7E7E7E),size: 24,
                    ),
                  ),

                ],
              ),
            ],
          );
        }
        return Container();
      },
    );
  }

  String formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
