import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify_app/domain/entities/auth/user.dart';
import 'package:spotify_app/domain/usecases/auth/get_user.dart';

import '../../../service_locator.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileLoading());
  Future<void> getUser() async {
    var user = await sl<GetUserUseCase>().call();
    user.fold(
        (l){
          emit(ProfileFailure());

        },
          (userEntity){
          emit(ProfileLoaded(userEntity: userEntity));
    }
    
    );
  }
}
