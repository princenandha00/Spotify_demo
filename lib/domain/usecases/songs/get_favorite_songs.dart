import 'package:dartz/dartz.dart';
import 'package:spotify_app/core/usecase/usecase.dart';
import 'package:spotify_app/domain/repository/song/song.dart';
import 'package:spotify_app/service_locator.dart';

class GetFavoriteSongsUseCase implements UseCase<Either,dynamic>{
  @override
  Future<Either> call({params})async {
    return await sl<SongRepository>().getUserFacoriteSongs();
  }

}
