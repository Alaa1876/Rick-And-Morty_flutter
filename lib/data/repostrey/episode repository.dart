import 'package:rickandmorty/data/models/episodes.dart';
import 'package:rickandmorty/data/webservices/episodewebservices.dart';

class EpisodeRepository {
  final Episodewebservices webService;

  EpisodeRepository(this.webService);

  Future<List<Episode>> fetchEpisodes(List<String> urls) async {
    return await webService.getEpisodes(urls);
  }
}