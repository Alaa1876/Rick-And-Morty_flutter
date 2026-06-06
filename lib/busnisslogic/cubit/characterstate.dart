import 'package:rickandmorty/data/models/characters.dart';

abstract class CharacterState {}

class CharacterInitial extends CharacterState {}

class CharacterLoading extends CharacterState {}

class CharacterLoaded extends CharacterState {
  final List<Character> characters;
  final int currentPage;
  final int totalPages;
  CharacterLoaded(this.characters, this.currentPage, this.totalPages);
}

class CharacterError extends CharacterState {
  final String message;
  CharacterError(this.message);
}