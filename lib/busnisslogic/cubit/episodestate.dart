import 'package:rickandmorty/data/models/episodes.dart';

abstract class EpisodeState {}

class EpisodeInitial extends EpisodeState {}

class EpisodeLoading extends EpisodeState {}

class EpisodeLoaded extends EpisodeState {
  final List<Episode> episodes;
  EpisodeLoaded(this.episodes);
}

class EpisodeError extends EpisodeState {
  final String message;
  EpisodeError(this.message);
}