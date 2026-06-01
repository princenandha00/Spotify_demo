import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify_app/domain/usecases/songs/get_favorite_songs.dart';

import '../../../domain/entities/auth/user.dart';
import '../../../domain/entities/song/song.dart';
import '../../../service_locator.dart';

part 'favorite_songs_state.dart';

class FavoriteSongsCubit extends Cubit<FavoriteSongsState> {
  FavoriteSongsCubit() : super(FavoriteSongsLoading());
  List <SongEntity>  favoriteSongs = [];
  Future<void> getFavoriteSongs() async {
    var result = await sl<GetFavoriteSongsUseCase>().call();
    result.fold(
            (l){
          emit(FavoriteSongsFailure());

        },
            (r){
              favoriteSongs = r;
          emit(FavoriteSongsLoaded (favoriteSongs:favoriteSongs));
        }

    );
  }
  void removesong(int index){
    favoriteSongs.removeAt(index);
    emit(FavoriteSongsLoaded(favoriteSongs: favoriteSongs));
  }
}

