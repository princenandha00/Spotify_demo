
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spotify_app/domain/entities/song/song.dart';

class SongModel {

   String ? title;
   String ? artist;
    num ? duration;
   String? imageUrl;
   String? songUrl;
   Timestamp ? releasedate;
   bool ? isFavorite;
   String ? songId;



  SongModel({required this.title, required this.artist, required this.duration,required this.releasedate,required this.imageUrl,this.songUrl,required this.isFavorite, required this.songId});
  SongModel.fromJson(Map<String,dynamic>data){
    title = data['title'];
    artist = data['artist'];
    duration = data['duration'];
    imageUrl = data['imageUrl'];
    songUrl = data['songUrl'];
    releasedate = data['releasedate'];
    isFavorite = data ['isFavorite'];
    songId = data['songId'];


  }

}
extension SongModelX on SongModel {

  SongEntity toEntity(){
    return SongEntity(
      title : title! ,
      artist : artist!,
      duration :  duration!,
      releasedate :  releasedate!,
      imageUrl :  imageUrl!,
      songUrl :  songUrl!,
      isFavorite: isFavorite!,
      songId : songId!,
    );
  }
}

