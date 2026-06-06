import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rickandmorty/busnisslogic/cubit/locationCubit.dart';
import 'package:rickandmorty/busnisslogic/cubit/locationState.dart';
import 'package:rickandmorty/consrants.dart';
import 'package:rickandmorty/presentation/widgets/custom_app_bar.dart';
import 'package:rickandmorty/presentation/widgets/paginationBar.dart';

class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.darkTheme.scaffoldBackgroundColor,
      appBar: const CustomAppBar(title: 'Locations'),
      body: OfflineBuilder(
        connectivityBuilder: (
            BuildContext context,
            List<ConnectivityResult> connectivity,
            Widget child,
            ) {
          final bool connected =
          !connectivity.contains(ConnectivityResult.none);

          if (!connected) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.wifi_off,
                    color: Constants.portalGreen,
                    size: 80,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Internet Connection',
                    style: GoogleFonts.orbitron(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please check your connection',
                    style: GoogleFonts.poppins(
                      color: Colors.white54,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          }

          return BlocBuilder<LocationCubit, LocationState>(
            builder: (context, state) {
              if (state is LocationLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Constants.portalGreen),
                );
              }
              if (state is LocationError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 60),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        style: GoogleFonts.poppins(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }
              if (state is LocationLoaded) {
                return Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.locations.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final location = state.locations[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: Constants.darkTheme.cardTheme.color,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Constants.portalGreen.withValues(alpha: 0.5),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Constants.portalGreen.withValues(alpha: 0.1),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Constants.portalGreen.withValues(alpha: 0.15),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Icon(
                                          Icons.public,
                                          color: Constants.portalGreen,
                                          size: 26,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          location.name,
                                          style: GoogleFonts.orbitron(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Divider(
                                    color: Constants.portalGreen.withValues(alpha: 0.3),
                                    thickness: 1,
                                  ),
                                  const SizedBox(height: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInfoChip(
                                          Icons.category,
                                          location.type,
                                          Constants.portalGreen),
                                      const SizedBox(height: 6),
                                      _buildInfoChip(
                                          Icons.diamond,
                                          location.dimension == 'unknown'
                                              ? 'Unknown'
                                              : location.dimension,
                                          Colors.cyanAccent),
                                      const SizedBox(height: 6),
                                      _buildInfoChip(
                                          Icons.people,
                                          '${location.residents.length} residents',
                                          Colors.orangeAccent),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    PaginationBar(
                      currentPage: state.currentPage,
                      totalPages: state.totalPages,
                      onPageChanged: (page) =>
                          context.read<LocationCubit>().getAllLocations(page),
                    ),
                  ],
                );
              }
              return const SizedBox();
            },
          );
        },
        child: const SizedBox(),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}