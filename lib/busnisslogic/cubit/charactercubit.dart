import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty/busnisslogic/cubit/characterstate.dart';
import 'package:rickandmorty/data/repostrey/characterrepostrey.dart';
import 'package:rickandmorty/data/models/characters.dart';
import 'dart:async';

class CharacterCubit extends Cubit<CharacterState> {
  final CharacterRepostery repostery;
  List<Character> characters = [];
  bool issearching = false;
  int currentpage = 1;
  int totalpage = 1;
  Timer? _searchTimer;

  CharacterCubit(this.repostery) : super(CharacterInitial());

  void getAllCharacters({int page=1,String name=''}) {
    emit(CharacterLoading());
    repostery.Fetchcharacter(page:page,name: name).then((result) {
      characters = result['characters'];
      currentpage = page;
      totalpage = result['totalPage'];
      emit(CharacterLoaded(characters, currentpage, totalpage));
    }).catchError((error) {
      emit(CharacterError("Failed to load characters: $error"));
    });
  }

  void searchcharacter(String name) {
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 500), () {
      if (name.isEmpty) {
        getAllCharacters(page: 1);
      } else {
        getAllCharacters(page: 1, name: name);
      }
    });
  }


void stopsearching() {
   issearching  = false;
  _searchTimer?.cancel();
   getAllCharacters(page: 1);
}

void startSearching() {
  issearching = true;
  emit(CharacterLoaded(characters, currentpage, totalpage));
}



@override
Future<void> close() {
  _searchTimer?.cancel();
  return super.close();
}

}