import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:rickandmorty/busnisslogic/cubit/charactercubit.dart';
import 'package:rickandmorty/busnisslogic/cubit/characterstate.dart';
import 'package:rickandmorty/presentation/widgets/characteritem.dart';
import 'package:rickandmorty/consrants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rickandmorty/presentation/widgets/paginationBar.dart';
import 'package:rickandmorty/presentation/widgets/portalBackground.dart';
import 'package:shimmer/shimmer.dart';


class CharactersScreen extends StatelessWidget {
  const CharactersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder<CharacterCubit, CharacterState>(
          builder: (context, state) {
            final cubit = context.read<CharacterCubit>();
            return AppBar(
              title: cubit.issearching
                  ? TextField(
                decoration: InputDecoration(
                  hintText: "Search a character...",
                  hintStyle: GoogleFonts.poppins(
                    color: Colors.white54,
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.white54),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.white54),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.white),
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.white54),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.1),
                ),
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
                autofocus: true,
                onChanged: (query) {
                  context.read<CharacterCubit>().searchcharacter(query);
                },
              )
                  : ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Colors.white, Colors.white70],
                ).createShader(bounds),
                child: Text(
                  'RICK & MORTY',
                  style: GoogleFonts.orbitron(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    letterSpacing: 2,
                  ),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.location_on, color: Colors.red),
                  onPressed: () => Navigator.pushNamed(context, 'locations'),
                ),
                IconButton(
                  icon: Icon(
                    cubit.issearching ? Icons.close : Icons.search,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    if (cubit.issearching) {
                      cubit.stopsearching();
                    } else {
                      ModalRoute.of(context)!.addLocalHistoryEntry(
                        LocalHistoryEntry(onRemove: cubit.stopsearching),
                      );
                      cubit.startSearching();
                    }
                  },
                ),
              ],
              centerTitle: true,
              elevation: 0,
              flexibleSpace: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Constants.portalGreen, Constants.spaceBlue],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            );
          },
        ),
      ),
      // Background مع Portal circles
      body: PortalBackground(
        child: Stack(
        children: [
          // Background داكن
          Container(
            color: Constants.spaceBlue,
          ),
          // Portal circles في الـ background
          Positioned(
            top: -50,
            right: -50,
            child: _buildBackgroundCircle(200),
          ),
          Positioned(
            bottom: 100,
            left: -80,
            child: _buildBackgroundCircle(250),
          ),
          Positioned(
            top: 300,
            right: -100,
            child: _buildBackgroundCircle(180),
          ),
          // المحتوى
          OfflineBuilder(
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
                          size: 80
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

              return BlocBuilder<CharacterCubit, CharacterState>(
                builder: (context, state) {
                  if (state is CharacterLoading) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey[850]!,
                      highlightColor: Colors.grey[700]!,
                      child: GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 11,
                          mainAxisSpacing: 11,
                          childAspectRatio: 4 / 5,
                        ),
                        itemCount: 10,
                        itemBuilder: (ctx, index) {
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[850],
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color:
                                Constants.portalGreen.withValues(alpha: 0.3),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }

                  if (state is CharacterLoaded) {
                    return Column(
                      children: [
                        // Page indicator

                        // الـ Grid
                        Expanded(
                          child: GridView.builder(
                            padding: const EdgeInsets.all(12),
                            gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                              childAspectRatio: 4 / 4,
                            ),
                            itemCount: state.characters.length,
                            itemBuilder: (ctx, index) {
                              return CharacterItem(
                                  character: state.characters[index]
                              );
                            },
                          ),
                        ),

                        // Pagination زي الصورة
                        if (!context.read<CharacterCubit>().issearching)
                          PaginationBar(
                            currentPage: state.currentPage,
                            totalPages: state.totalPages,
                            onPageChanged: (page) => context
                                .read<CharacterCubit>()
                                .getAllCharacters(page: page),
                          ),

                      ],
                    );
                  }

                  if (state is CharacterError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                              Icons.error_outline,
                              color: Colors.red,
                              size: 60
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.message,
                            style: GoogleFonts.poppins(
                                color: Colors.white
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  return const SizedBox();
                },
              );
            },
            child: const SizedBox(),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildBackgroundCircle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Constants.portalGreen.withValues(alpha: 0.05),
          width: 2,
        ),
      ),
    );
  }
}

