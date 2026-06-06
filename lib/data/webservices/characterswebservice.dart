import 'package:dio/dio.dart';

class CharacterWebService{
  late Dio dio;

  CharacterWebService(){
    BaseOptions options=BaseOptions(
      baseUrl: "https://rickandmortyapi.com/api",
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    );
    dio=Dio(options);
  }

  Future<Map<String, dynamic>> getAllCharacters({int page=1,String name= ''}) async {
    try {
      Response response = await dio.get(
        "/character",
        queryParameters: {
          'page': page,// بتبعت رقم الـ page

          if (name.isNotEmpty) 'name': name,
        },
      );
      return response.data; // بترجع results + info كلهم
    } catch (e) {
      print(e.toString());
      return {};
    }
  }
}

