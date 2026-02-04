import 'package:flutter/material.dart';
import 'package:anime_quiz_app/utils/color_utils.dart';
import '../models/anime.dart';
import '../data/anime_database.dart';
import 'welcome_screen.dart';
import 'anime_detail_screen.dart';
import '../services/anime_api_service.dart';

class ResultsScreen extends StatefulWidget {
  final Map<String, String> userPreferences;

  const ResultsScreen({Key? key, required this.userPreferences}) : super(key: key);

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> with SingleTickerProviderStateMixin {
  List<Anime> _recommendations = [];
  late AnimationController _animationController;

  @override
void initState() {
  super.initState();
  _loadRecommendations();
  _animationController = AnimationController(
    duration: const Duration(milliseconds: 1500),
    vsync: this,
  );
  _animationController.forward();
}

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadRecommendations() async {
    // First try API
    String? genre = widget.userPreferences['genre'];
    List<Anime> apiResults = [];
    
    if (genre != null) {
      apiResults = await AnimeApiService.searchAnimeByGenre(genre);
    }
    
    // If API fails or returns nothing, fall back to local database
    if (apiResults.isEmpty) {
      apiResults = AnimeDatabase.getRecommendations(widget.userPreferences, 5);
    } else {
      // Filter API results based on user preferences
      apiResults = _filterByPreferences(apiResults);
    }
    
    setState(() {
      _recommendations = apiResults.take(5).toList();
    });
  }

  List<Anime> _filterByPreferences(List<Anime> animeList) {
    // Score each anime
    List<MapEntry<Anime, int>> scoredAnime = animeList.map((anime) {
      int score = anime.calculateMatchScore(widget.userPreferences);
      return MapEntry(anime, score);
    }).toList();
    
    // Sort by score
    scoredAnime.sort((a, b) => b.value.compareTo(a.value));
    
    return scoredAnime.map((entry) => entry.key).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Show loading while recommendations are being fetched
    if (_recommendations.isEmpty) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(color: Theme.of(context).colorScheme.onPrimary),
                const SizedBox(height: 20),
                Text(
                  'Finding your perfect anime...',
                  style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Icon(Icons.celebration, size: 60, color: Theme.of(context).colorScheme.onPrimary),
                    const SizedBox(height: 16),
                    Text(
                      'Your Perfect Matches!',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onPrimary),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Based on your preferences, here are ${_recommendations.length} anime we think you\'ll love',
                      style: TextStyle(fontSize: 16, color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.95)),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: _recommendations.length,
                    itemBuilder: (context, index) {
                      return FadeTransition(
                        opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                          CurvedAnimation(
                            parent: _animationController,
                            curve: Interval(index * 0.15, 0.5 + (index * 0.15), curve: Curves.easeOut),
                          ),
                        ),
                        child: SlideTransition(
                          position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
                            CurvedAnimation(
                              parent: _animationController,
                              curve: Interval(index * 0.15, 0.5 + (index * 0.15), curve: Curves.easeOut),
                            ),
                          ),
                          child: _buildAnimeCard(_recommendations[index], index),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const WelcomeScreen()),
                            (route) => false,
                          );
                        },
                        icon: const Icon(Icons.refresh, color: Color.fromARGB(255, 0, 0, 0)),
                        label: const Text('Retake Quiz', style: TextStyle(color: Colors.teal)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color.fromARGB(255, 235, 230, 230),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimeCard(Anime anime, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AnimeDetailScreen(anime: anime)),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: index == 0
                          ? Colors.amber
                          : Theme.of(context).colorScheme.primary.withOpacitySafe(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        '#${index + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: index == 0 ? Colors.white : Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  anime.hasRealImage
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            anime.imageUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Text('🎌', style: TextStyle(fontSize: 40));
                            },
                          ),
                        )
                      : Text(anime.imageUrl, style: const TextStyle(fontSize: 40)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(anime.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star, size: 16, color: Colors.amber),
                            const SizedBox(width: 4),
                            Text('${anime.rating}/10', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.75), fontWeight: FontWeight.w500)),
                            const SizedBox(width: 12),
                            Text('${anime.episodes} ${anime.episodes == 1 ? 'Movie' : 'eps'}', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.75))),
                          ],
                        ),
                      ],
                    ),                  ),                  Icon(Icons.arrow_forward_ios, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6), size: 20),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                anime.description,
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.9), height: 1.4),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: anime.genres.take(3).map((genre) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withOpacitySafe(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      genre,
                      style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w500),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}