part of 'news_song_cubit.dart';

@immutable
sealed class NewsSongState {}


final class NewsSongLoading extends NewsSongState {}
final class NewsSongLoaded extends NewsSongState {
  final List<SongEntity> songs;
  NewsSongLoaded({required this .songs});
}
final class NewsSongFailure extends NewsSongState {}
