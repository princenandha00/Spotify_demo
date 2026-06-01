part of 'mode_bloc.dart';

@immutable
sealed class ModeEvent {}
class DarkThemeEvent extends ModeEvent{}
class LightThemeEvent extends ModeEvent{}
