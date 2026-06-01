import 'package:dartz/dartz.dart';
import 'package:spotify_app/core/usecase/usecase.dart';
import 'package:spotify_app/domain/repository/song/song.dart';
import 'package:spotify_app/service_locator.dart';

class addOrRemoveFavoriteUseCase implements UseCase<Either,String> {
  @override
  Future<Either> call({ String ? params}) async {
    return await sl<SongRepository>().addOrRemoveFavoriteList(params!);
  }
}





