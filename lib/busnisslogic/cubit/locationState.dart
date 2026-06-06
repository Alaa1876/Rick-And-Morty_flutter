import 'package:rickandmorty/data/models/location.dart';

abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final List<Location> locations;
  final int currentPage;
  final int totalPages;

  LocationLoaded(this.locations, {
    required this.currentPage,
    required this.totalPages,
  });
}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}