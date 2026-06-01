import 'package:dartz/dartz.dart';

abstract class SongRepository {

  Future<Either> getNewsSong ();
  Future<Either> getPlayList ();
  Future<Either> addOrRemoveFavoriteList (String songId);
  Future<bool> isFavoriteSong (String songId);
  Future<Either> getUserFacoriteSongs ();

}