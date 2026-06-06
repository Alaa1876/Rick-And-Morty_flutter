import 'package:dio/dio.dart';
import 'package:rickandmorty/data/models/episodes.dart';

class Episodewebservices {
  late Dio dio;

  Episodewebservices() {
    dio = Dio(BaseOptions(
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ));
  }

  Future<List<Episode>> getEpisodes(List<String> urls) async {
    // استخرج الـ IDs من الـ URLs
    final ids = urls.map((url) => url.split('/').last).join(',');

    final response = await dio.get(
      'https://rickandmortyapi.com/api/episode/$ids',
    );

    // لو episode واحد بس، الـ API بيرجع object مش list
    if (response.data is List) {
      return (response.data as List)
          .map((json) => Episode.fromJson(json))
          .toList();
    } else {
      return [Episode.fromJson(response.data)];
    }
  }
}