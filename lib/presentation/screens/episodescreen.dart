import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rickandmorty/busnisslogic/cubit/episodecubit.dart';
import 'package:rickandmorty/busnisslogic/cubit/episodestate.dart';
import 'package:rickandmorty/consrants.dart';
import 'package:rickandmorty/presentation/widgets/custom_app_bar.dart';


class EpisodesScreen extends StatelessWidget {
  final List<String> episodeUrls;

  const EpisodesScreen({super.key, required this.episodeUrls});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.spaceBlue,
      appBar: const CustomAppBar(title: 'Episodes'),
      body: BlocBuilder<EpisodeCubit, EpisodeState>(
        builder: (context, state) {
          if (state is EpisodeLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Constants.portalGreen),
            );
          }
          if (state is EpisodeError) {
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
          if (state is EpisodeLoaded) {
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.episodes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final episode = state.episodes[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Constants.darkTheme.cardTheme.color,
                    borderRadius: BorderRadius.circular(15),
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
                    child: Row(
                      children: [
                        // رقم الحلقة
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Constants.portalGreen, Constants.spaceBlue],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            episode.episode,
                            style: GoogleFonts.orbitron(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // اسم الحلقة والتاريخ
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                episode.name,
                                style: GoogleFonts.orbitron(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today,
                                    color: Colors.white54,
                                    size: 12,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    episode.airDate,
                                    style: GoogleFonts.poppins(
                                      color: Colors.white54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // أيقونة
                        const Icon(
                          Icons.play_circle_outline,
                          color: Constants.portalGreen,
                          size: 28,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
