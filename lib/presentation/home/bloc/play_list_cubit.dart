import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify_app/domain/usecases/songs/get_play_list.dart';
import 'package:spotify_app/presentation/home/bloc/news_song_cubit.dart';

import '../../../domain/entities/song/song.dart';
import '../../../service_locator.dart';

part 'play_list_state.dart';

class PlayListCubit extends Cubit<PlayListState> {
  PlayListCubit() : super(PlayListLoading());


  Future<void> getPlayList() async {


    var returnedSongs = await sl<GetPlayListUseCase>().call();

    print(returnedSongs);

    returnedSongs.fold(

          (l) {



        emit(PlayListFailure());
      },

          (data) {


        emit(PlayListLoaded(songs: data));
      },

    );
  }
}
