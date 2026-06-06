import 'package:dio/dio.dart';


class LocationWebServices {
  late Dio dio;

  LocationWebServices() {
    dio = Dio(BaseOptions(
      baseUrl: "https://rickandmortyapi.com/api",
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ));
  }

  Future<Map<String, dynamic>> getAllLocations(int page) async {
    try {
      Response response = await dio.get(
          "/location",
          queryParameters:
          {'page': page})
      ;
      return {
        'results': response.data["results"],
        'pages': response.data["info"]["pages"],
      };
    }
      catch (e) {
      print(e.toString());
      rethrow;
    }
  }
  }
