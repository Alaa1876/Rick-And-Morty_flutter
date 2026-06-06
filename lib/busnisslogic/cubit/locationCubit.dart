import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty/busnisslogic/cubit/locationState.dart';
import 'package:rickandmorty/data/repostrey/locationRepository.dart';

class LocationCubit extends Cubit<LocationState> {
  final LocationRepository repository;

  LocationCubit(this.repository) : super(LocationInitial());

  Future<void> getAllLocations(int page) async {
    emit(LocationLoading());
    try {
      final data = await repository.FetchAllLocation (page);
      emit(LocationLoaded(
        data['locations'],
        currentPage: page,
        totalPages: data['pages'],
      ));
    } catch (e) {
      emit(LocationError("Failed to load locations: $e"));
    }
  }
}