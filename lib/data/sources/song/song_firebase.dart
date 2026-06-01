import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify_app/data/models/song/song.dart';
import 'package:spotify_app/domain/usecases/songs/isFavorite.dart';

import '../../../domain/entities/song/song.dart';
import '../../../service_locator.dart';

abstract class SongFirebaseService {

  Future<Either> getNewsSong();
  Future<Either> getPlayList();
  Future<Either> addOrRemoveFavoriteList (String songId);
  Future<bool> isFavoriteSong(String songId);
  Future<Either> getUserFacoriteSongs();
}
class SongFirebaseServiceImp1 extends SongFirebaseService {

  @override
  Future<Either> getNewsSong() async {

    try {

      List<SongEntity> songs = [];

      var data = await FirebaseFirestore.instance
          .collection('songs')
          .orderBy('releasedate', descending: true)
          .limit(6)
          .get();



      for (var element in data.docs) {
        var songModel =
        SongModel.fromJson(element.data());
        bool isFavorite = await sl<isFavoriteUseCase>().call(
          params: element.reference.id
        );
        songModel.isFavorite = isFavorite;
        songModel.songId = element.reference.id;
        songs.add(songModel.toEntity());
      }

      print("FINAL SONGS : $songs");

      return Right(songs);

    } catch (e) {

      print("ERROR : $e");

      return Left(e.toString());
    }
  }

  @override
  Future<Either> getPlayList() async{
    try {
      List<SongEntity> songs = [];

      var data = await FirebaseFirestore.instance
          .collection('songs')
          .orderBy('releasedate', descending: true)
          .get();

      print("TOTAL DOCS: ${data.docs.length}");

      for (var element in data.docs) {
        var songModel = SongModel.fromJson(element.data());
        bool isFavorite = await sl<isFavoriteUseCase>().call(
            params: element.reference.id
        );
        songModel.isFavorite = isFavorite;
        songModel.songId = element.reference.id;
        songs.add(songModel.toEntity());
      }


      print("FINAL SONGS : $songs");

      return Right(songs);

    } catch (e) {
      print("ERROR : $e");

      return Left(e.toString());
    }
    }

  @override
  Future<Either> addOrRemoveFavoriteList(String songId) async{
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
      late bool isFavorite = false;
      var user = firebaseAuth.currentUser;
      String uId = user!.uid;
      QuerySnapshot favoriteSongs = await firebaseFirestore
          .collection('users')
          .doc(uId)
          .collection('favorites')
          .where('songId', isEqualTo: songId)
          .get();
      if (favoriteSongs.docs.isNotEmpty) {
        await favoriteSongs.docs.first.reference.delete();
        isFavorite = false;
      } else {
        await firebaseFirestore.collection('users').doc(uId).collection(
            'favorites').add({
          'songId': songId,
          'addedDate': Timestamp.now(),
        });
        isFavorite = true;
      }
      return right(isFavorite);
    }catch (e){
      return left('an error occured');
    }
  }

  @override
  Future<bool> isFavoriteSong(String songId) async {
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
      late bool isFavorite = false;
      var user = firebaseAuth.currentUser;
      String uId = user!.uid;
      QuerySnapshot favoriteSongs = await firebaseFirestore
          .collection('users')
          .doc(uId)
          .collection('favorites')
          .where('songId', isEqualTo: songId)
          .get();
      if (favoriteSongs.docs.isNotEmpty) {
        return true;
      } else {

        return false;
      }
    }catch (e){
      return false;
    }
  }

  @override
  Future<Either> getUserFacoriteSongs() async {
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
      late bool isFavorite = false;
      var user = firebaseAuth.currentUser;
      List<SongEntity> favoriteSongs = [];
      String uId = user!.uid;
      QuerySnapshot favoritesSnapshot = await firebaseFirestore.collection('users').doc(uId).collection('favorites').get();
     for(var element in favoritesSnapshot.docs) {
       String songId = element['songId'];
       var song = await firebaseFirestore.collection('songs').doc(songId).get();
       SongModel songModel = SongModel.fromJson(song.data()!);
       songModel.isFavorite = true;
       songModel.songId = songId;
       favoriteSongs.add(songModel.toEntity());
     }
     return Right (favoriteSongs);

    }catch (e){
      return Left('An arror Occured');
    }
  }
}