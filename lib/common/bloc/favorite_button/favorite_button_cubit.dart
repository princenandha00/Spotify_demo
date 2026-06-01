import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify_app/domain/usecases/songs/addOrRemoveFavorite.dart';

import '../../../service_locator.dart';

part 'favorite_button_state.dart';

class FavoriteButtonCubit extends Cubit<FavoriteButtonState> {
  FavoriteButtonCubit() : super(FavoriteButtonInitial());
   Future <void>  favoriteButtonUpdated(String songId) async{
     var result = await sl<addOrRemoveFavoriteUseCase>().call(
       params: songId
     );
     result.fold(
         (l){},
         (isFavorite){
           emit(FavoriteButtonUpdated(
             isFavorite :isFavorite
           ));
         },

     );
   }
}
