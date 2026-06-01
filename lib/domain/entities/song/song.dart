import 'package:cloud_firestore/cloud_firestore.dart';

class SongEntity{

final String title;
final String artist;
final num duration;
final Timestamp releasedate;
final  String imageUrl;
final  String songUrl;
final bool  isFavorite ;
final String  songId;




  SongEntity({ required this.title,required this.artist,required this.duration,required this.releasedate,required this.imageUrl,required this.songUrl, required this.isFavorite,required this.songId});

}