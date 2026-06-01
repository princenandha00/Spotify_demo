import 'package:get_it/get_it.dart';
import 'package:spotify_app/data/repository/auth/auth_repository.dart';
import 'package:spotify_app/data/repository/song/song_RepositoryImpl.dart';
import 'package:spotify_app/data/sources/auth_firebase.dart';
import 'package:spotify_app/data/sources/song/song_firebase.dart';
import 'package:spotify_app/domain/repository/auth/auth.dart';
import 'package:spotify_app/domain/repository/song/song.dart';
import 'package:spotify_app/domain/usecases/auth/get_user.dart';
import 'package:spotify_app/domain/usecases/songs/addOrRemoveFavorite.dart';
import 'package:spotify_app/domain/usecases/songs/get_favorite_songs.dart';
import 'package:spotify_app/domain/usecases/songs/get_news_songs.dart';
import 'package:spotify_app/domain/usecases/songs/get_play_list.dart';
import 'package:spotify_app/domain/usecases/songs/isFavorite.dart';

import 'domain/usecases/auth/signin.dart';
import 'domain/usecases/auth/signup.dart';

final sl = GetIt.instance;
Future<void> initilizeDependecies() async{
  sl.registerSingleton<AuthFirebaseServices>(
    AuthFirebaseServiceImp1()
  );
  sl.registerSingleton<SongFirebaseService>(
     SongFirebaseServiceImp1()
  );

  sl.registerSingleton<AuthRepository>(
      AuthRepositoryImp1()
  );
  sl.registerSingleton<SongRepository>(
     SongRepositoryImpl()
  );
  sl.registerSingleton<SignupUseCase>(
      SignupUseCase()
  );

  sl.registerSingleton<SigninUseCase>(
     SigninUseCase()
  );
  sl.registerSingleton<GetNewsSongsUseCase>(
      GetNewsSongsUseCase()
  );
  sl.registerSingleton<GetPlayListUseCase>(
     GetPlayListUseCase()
  );

  sl.registerSingleton<addOrRemoveFavoriteUseCase>(
     addOrRemoveFavoriteUseCase()
  );

  sl.registerSingleton<isFavoriteUseCase>(
      isFavoriteUseCase()
  );

  sl.registerSingleton<GetUserUseCase>(
      GetUserUseCase()
  );


  sl.registerSingleton<GetFavoriteSongsUseCase>(
      GetFavoriteSongsUseCase()
  );
}