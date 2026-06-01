import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/bloc/favorite_button/favorite_button_cubit.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';
import 'package:spotify_app/core/configs/themes/app_colors.dart';
import 'package:spotify_app/domain/entities/song/song.dart';

import '../../presentation/home/bloc/play_list_cubit.dart';
import '../../presentation/profile/block/favorite_songs_cubit.dart';

class FavoriteButton extends StatelessWidget {

  final SongEntity songEntity;
  final Function? function;

  const FavoriteButton({
    required this.songEntity,
    super.key,
    this.function,
  });

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (context) => FavoriteButtonCubit(),

      child: BlocBuilder<FavoriteButtonCubit, FavoriteButtonState>(
        builder: (context, state) {

          bool isFavorite = songEntity.isFavorite;

          if (state is FavoriteButtonUpdated) {
            isFavorite = state.isFavorite;
          }

          return IconButton(

            onPressed: () async {

              await context
                  .read<FavoriteButtonCubit>()
                  .favoriteButtonUpdated(songEntity.songId);

              context.read<FavoriteSongsCubit>().getFavoriteSongs();



              if (function != null) {
                function!();
              }
            },

            icon: Icon(
              isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border_outlined,

              size: 25,
              color: context.isDarkMode ? Color(0XFF565656):Color(0XFFB4B4B4)
            ),
          );
        },
      ),
    );
  }
}