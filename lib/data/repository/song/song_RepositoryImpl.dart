import 'package:dartz/dartz.dart';
import 'package:spotify_app/data/sources/song/song_firebase.dart';
import 'package:spotify_app/domain/repository/song/song.dart';

import '../../../service_locator.dart';

class SongRepositoryImpl extends SongRepository {
  @override
  Future<Either> getNewsSong() async{
    return await sl <SongFirebaseService>().getNewsSong();
  }

  @override
  Future<Either> getPlayList() async {
    return await sl <SongFirebaseService>().getPlayList();
  }

  @override
  Future<Either> addOrRemoveFavoriteList(String songId) async{
    return await sl <SongFirebaseService>().addOrRemoveFavoriteList(songId);
  }

  @override
  Future<bool> isFavoriteSong(String songId)async {
    return await sl <SongFirebaseService>().isFavoriteSong(songId);
  }

  @override
  Future<Either> getUserFacoriteSongs() async {
    return await sl <SongFirebaseService>().getUserFacoriteSongs();
  }


}