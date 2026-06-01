part of 'mode_bloc.dart';

@immutable
sealed class ModeState {}

final class lightThemeState extends ModeState {}
final class darkThemeState extends ModeState {}
