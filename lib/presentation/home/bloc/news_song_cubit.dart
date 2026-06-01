import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/domain/usecases/songs/get_news_songs.dart';

import '../../../service_locator.dart';

part 'news_song_state.dart';
class NewsSongCubit extends Cubit<NewsSongState> {

  NewsSongCubit() : super(NewsSongLoading());

  Future<void> getNewsSongs() async {

    print("CUBIT STARTED");

    var returnedSongs = await sl<GetNewsSongsUseCase>().call();

    print(returnedSongs);

    returnedSongs.fold(

          (l) {

        print("ERROR : $l");

        emit(NewsSongFailure());
      },

          (data) {

        print("DATA : $data");

        emit(NewsSongLoaded(songs: data));
      },

    );
  }
}