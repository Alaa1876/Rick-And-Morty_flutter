import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty/busnisslogic/cubit/episodestate.dart';
import 'package:rickandmorty/data/repostrey/episode%20repository.dart';


class EpisodeCubit extends Cubit<EpisodeState> {
  final EpisodeRepository repository;

  EpisodeCubit(this.repository) : super(EpisodeInitial());

  Future<void> getEpisodes(List<String> urls) async {
    emit(EpisodeLoading());
    try {
      final episodes = await repository.fetchEpisodes(urls);
      emit(EpisodeLoaded(episodes));
    } catch (e) {
      emit(EpisodeError("Failed to load episodes: $e"));
    }
  }
}