import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rickandmorty/data/models/characters.dart';
import 'package:rickandmorty/consrants.dart';
import 'package:rickandmorty/presentation/widgets/PulseGradientIconDivider.dart';

class CharacterDetails extends StatelessWidget {
  final Character character;
  const CharacterDetails({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final theme = Constants.darkTheme;

    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Constants.spaceBlue,
              expandedHeight: MediaQuery.of(context).size.height * 0.45,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: theme.primaryColor,
                          blurRadius: 12,
                          offset: const Offset(1, 8),
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        Positioned.fill(
                          child: Hero(
                            tag: 'character-${character.id}',
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.network(
                                character.image,
                                fit: BoxFit.cover,
                                height: double.infinity,
                                width: double.infinity,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          child: Text(
                            character.name,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.acme(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: const [
                                Shadow(
                                  offset: Offset(1, 1),
                                  blurRadius: 4,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: Colors.black54,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(
                      color: Constants.portalGreen,
                      width: 3,
                    ),
                  ),
                  color: theme.cardTheme.color,
                  shadowColor: Colors.blueAccent,
                  child:Column(
                    children: [
                      _buildDetailRow(Icons.info, Constants.portalGreen, 'Status', character.status, theme),
                      const PulseGradientIconDivider(startColor: Constants.portalGreen, endColor: Colors.blue, icon: Icons.star),
                      _buildDetailRow(Icons.pets, Constants.portalGreen, 'Species', character.species, theme),
                      const PulseGradientIconDivider(startColor: Constants.portalGreen, endColor: Colors.blue, icon: Icons.star),
                      _buildDetailRow(Icons.person, Constants.portalGreen, 'Gender', character.gender, theme),
                      const PulseGradientIconDivider(startColor: Constants.portalGreen, endColor: Colors.blue, icon: Icons.star),
                      _buildDetailRow(Icons.public, Constants.portalGreen, 'Origin', character.originName, theme),
                      const PulseGradientIconDivider(startColor: Constants.portalGreen, endColor: Colors.blue, icon: Icons.star),
                      _buildDetailRow(Icons.location_on, Constants.portalGreen, 'Current Location', character.locationName, theme),

                      // الزر هنا مباشرة داخل الـ Column
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Constants.portalGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () => Navigator.pushNamed(
                            context,
                            'episodes',
                            arguments: character.episodes,
                          ),
                          icon: const Icon(Icons.tv, color: Colors.black),
                          label: Text(
                            'Episodes (${character.episodes.length})',
                            style: GoogleFonts.orbitron(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  Widget _buildDetailRow(
      IconData icon,
      Color color,
      String title,
      String value,
      ThemeData theme,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.orbitron(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: theme.textTheme.bodyMedium?.color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}