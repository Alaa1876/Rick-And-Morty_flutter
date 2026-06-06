import 'package:rickandmorty/data/models/location.dart';
import 'package:rickandmorty/data/webservices/locationWebservices.dart';

class LocationRepository{
  late final LocationWebServices webServices;
  LocationRepository(this.webServices);

  Future<Map<String, dynamic>> FetchAllLocation (int page)async{
   final Locationsjason=await webServices.getAllLocations(page);
    return {
      'locations': (Locationsjason['results'] as List)
        .map<Location>((l) => Location.fromJson(l))
        .toList(),
      'pages':Locationsjason['pages'],
    };
  }



}