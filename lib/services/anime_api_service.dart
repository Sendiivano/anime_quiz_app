import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime.dart';

class AnimeApiService {
  static const String baseUrl = 'https://api.jikan.moe/v4';

  // Search anime by genre
  static Future<List<Anime>> searchAnimeByGenre(String genre) async {
    try {
      // Genre IDs from MyAnimeList
      Map<String, int> genreMap = {
        'action': 1,
        'adventure': 2,
        'comedy': 4,
        'drama': 8,
        'romance': 22,
        'scifi': 24,
        'thriller': 41,
        'sports': 30,
      };

      int? genreId = genreMap[genre.toLowerCase()];
      if (genreId == null) genreId = 1; // Default to action

      final response = await http.get(
        Uri.parse('$baseUrl/anime?genres=$genreId&order_by=score&sort=desc&limit=10'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List<dynamic> animeList = data['data'];

        return animeList.map((animeJson) {
          return Anime(
            title: animeJson['title'] ?? 'Unknown',
            description: animeJson['synopsis'] ?? 'No description available.',
            genres: (animeJson['genres'] as List?)
                    ?.map((g) => g['name'] as String)
                    .toList() ??
                ['Unknown'],
            type: genre.toLowerCase(),
            setting: _determineSetting(animeJson),
            tone: _determineTone(animeJson),
            episodes: animeJson['episodes'] ?? 0,
            rating: (animeJson['score'] ?? 0.0).toDouble(),
            imageUrl: animeJson['images']?['jpg']?['image_url'] ?? '',
          );
        }).toList();
      } else {
        throw Exception('Failed to load anime');
      }
    } catch (e) {
      print('Error fetching anime: $e');
      return [];
    }
  }

  // Get top anime (general recommendations)
  static Future<List<Anime>> getTopAnime() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/top/anime?limit=25'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List<dynamic> animeList = data['data'];

        return animeList.map((animeJson) {
          return Anime(
            title: animeJson['title'] ?? 'Unknown',
            description: animeJson['synopsis'] ?? 'No description available.',
            genres: (animeJson['genres'] as List?)
                    ?.map((g) => g['name'] as String)
                    .toList() ??
                ['Unknown'],
            type: _determineType(animeJson),
            setting: _determineSetting(animeJson),
            tone: _determineTone(animeJson),
            episodes: animeJson['episodes'] ?? 0,
            rating: (animeJson['score'] ?? 0.0).toDouble(),
            imageUrl: animeJson['images']?['jpg']?['image_url'] ?? '',
          );
        }).toList();
      } else {
        throw Exception('Failed to load anime');
      }
    } catch (e) {
      print('Error fetching top anime: $e');
      return [];
    }
  }

  // Helper: Determine type from genres
  static String _determineType(Map<String, dynamic> animeJson) {
    List<dynamic>? genres = animeJson['genres'];
    if (genres == null) return 'action';

    for (var genre in genres) {
      String name = genre['name'].toString().toLowerCase();
      if (name.contains('action')) return 'action';
      if (name.contains('romance')) return 'romance';
      if (name.contains('comedy')) return 'comedy';
      if (name.contains('thriller') || name.contains('mystery')) return 'thriller';
      if (name.contains('adventure')) return 'adventure';
      if (name.contains('sci-fi') || name.contains('space')) return 'scifi';
      if (name.contains('slice of life')) return 'sliceoflife';
      if (name.contains('sports')) return 'sports';
    }
    return 'action';
  }

  // Helper: Determine setting from genres/themes
  static String _determineSetting(Map<String, dynamic> animeJson) {
    List<dynamic>? genres = animeJson['genres'];
    if (genres == null) return 'modern';

    for (var genre in genres) {
      String name = genre['name'].toString().toLowerCase();
      if (name.contains('fantasy') || name.contains('magic')) return 'fantasy';
      if (name.contains('sci-fi') || name.contains('space') || name.contains('mecha')) return 'scifi';
      if (name.contains('historical') || name.contains('samurai')) return 'historical';
    }
    return 'modern';
  }

  // Helper: Determine tone from genres
  static String _determineTone(Map<String, dynamic> animeJson) {
    List<dynamic>? genres = animeJson['genres'];
    if (genres == null) return 'serious';

    for (var genre in genres) {
      String name = genre['name'].toString().toLowerCase();
      if (name.contains('horror') || name.contains('psychological')) return 'dark';
      if (name.contains('comedy') || name.contains('parody')) return 'lighthearted';
      if (name.contains('drama')) return 'serious';
    }

    double score = (animeJson['score'] ?? 7.0).toDouble();
    if (score >= 8.5) return 'inspiring';
    return 'serious';
  }
}