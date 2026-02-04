class Anime {
  final String title;
  final String description;
  final List<String> genres;
  final String type;
  final String setting;
  final String tone;
  final int episodes;
  final double rating;
  final String imageUrl;
  bool get hasRealImage => imageUrl.startsWith('http');
  String get displayImage => hasRealImage ? imageUrl : imageUrl;

  Anime({
    required this.title,
    required this.description,
    required this.genres,
    required this.type,
    required this.setting,
    required this.tone,
    required this.episodes,
    required this.rating,
    required this.imageUrl,
  });

  int calculateMatchScore(Map<String, String> userPreferences) {
    int score = 0;

    if (userPreferences['genre']?.toLowerCase() == type.toLowerCase()) {
      score += 40;
    }

    if (userPreferences['setting']?.toLowerCase() == setting.toLowerCase()) {
      score += 25;
    }

    if (userPreferences['tone']?.toLowerCase() == tone.toLowerCase()) {
      score += 20;
    }

    String? lengthPref = userPreferences['length'];
    if (lengthPref == 'short' && episodes <= 13) {
      score += 10;
    } else if (lengthPref == 'medium' && episodes > 13 && episodes <= 26) {
      score += 10;
    } else if (lengthPref == 'long' && episodes > 26) {
      score += 10;
    }

    String? popularityPref = userPreferences['popularity'];
    if (popularityPref == 'popular' && rating >= 8.5) {
      score += 5;
    } else if (popularityPref == 'hidden_gem' && rating >= 7.5 && rating < 8.5) {
      score += 5;
    }

    return score;
  }
}