import 'package:bloc/bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:meta/meta.dart';

part 'mode_event.dart';
part 'mode_state.dart';

class ModeBloc extends HydratedBloc<ModeEvent, ModeState> {
  ModeBloc() : super((lightThemeState())) {
    on<DarkThemeEvent>((event, emit) {
      emit(darkThemeState());
    });
    on<LightThemeEvent>((event, emit) {
      emit(lightThemeState());
    });
  }

  @override
  ModeState? fromJson(Map<String, dynamic> json) {
    final isDark = json['isDark'];
    if (isDark == true) {
      return darkThemeState();
    }
    else {
      return lightThemeState();
    }
    throw UnimplementedError();
  }

  @override
  Map<String, dynamic>? toJson(ModeState state) {
    return {
      'isDark': state is darkThemeState
    };
    throw UnimplementedError();
  }

}
