import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty/busnisslogic/cubit/charactercubit.dart';
import 'package:rickandmorty/busnisslogic/cubit/episodecubit.dart';
import 'package:rickandmorty/busnisslogic/cubit/locationCubit.dart';
import 'package:rickandmorty/data/models/characters.dart';
import 'package:rickandmorty/data/repostrey/characterrepostrey.dart';
import 'package:rickandmorty/data/repostrey/episode%20repository.dart';
import 'package:rickandmorty/data/repostrey/locationRepository.dart';
import 'package:rickandmorty/data/webservices/characterswebservice.dart';
import 'package:rickandmorty/data/webservices/episodewebservices.dart';
import 'package:rickandmorty/data/webservices/locationWebservices.dart';
import 'package:rickandmorty/presentation/screens/characterdetails.dart';
import 'package:rickandmorty/presentation/screens/chractersscreen.dart';
import 'package:rickandmorty/presentation/screens/episodescreen.dart';
import 'package:rickandmorty/presentation/screens/locationScreen.dart';
import 'package:rickandmorty/presentation/screens/splashScreen.dart';


class AppRouter{
  late CharacterRepostery characterRepostery;
  late CharacterCubit characterCubit;
  late EpisodeRepository episodeRepository;
  late EpisodeCubit episodeCubit;
  late LocationRepository locationRepository;

  AppRouter(){
    characterRepostery=CharacterRepostery(CharacterWebService());
    characterCubit=CharacterCubit(characterRepostery);

    episodeRepository=EpisodeRepository(Episodewebservices());
    episodeCubit=EpisodeCubit(episodeRepository);

    locationRepository=LocationRepository(LocationWebServices());

  }

Route ? generateRoute (RouteSettings settings){
  switch (settings.name){

    case '/':
  return MaterialPageRoute(
  builder: (_) => BlocProvider.value(
  value: characterCubit..getAllCharacters(page: 1),
  child: const CharactersScreen(),
  ),
  );
    case 'details':
      final character=settings.arguments as Character;
      return MaterialPageRoute(
          builder: (_)=>CharacterDetails(character:character)
      );

    case 'episodes':
      final episodes = settings.arguments as List<String>;
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => EpisodeCubit(episodeRepository)..getEpisodes(episodes),
          child: EpisodesScreen(episodeUrls: episodes), // شاشة خاصة بالحلقات
        ),
      );

    case 'splash':
      return MaterialPageRoute(
        builder: (_) => const SplashScreen(),
      );

    case 'locations':
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => LocationCubit( locationRepository )..getAllLocations(1),
          child: const LocationsScreen(),
        ),
      );
  }

}

}