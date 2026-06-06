import 'package:rickandmorty/data/models/characters.dart';
import 'package:rickandmorty/data/webservices/characterswebservice.dart';

class CharacterRepostery {

final CharacterWebService webService;

  CharacterRepostery(this.webService);

Future <Map<String,dynamic>> Fetchcharacter({int page=1,String name =''})async{
  final json=await webService.getAllCharacters(page: page,name:name );
  return{
    'characters':(json['results']as List)
        .map<Character>((c)=>Character.fromJson(c))
    .toList(),
    'totalPage':json['info']['pages'],
  } ;

}


}