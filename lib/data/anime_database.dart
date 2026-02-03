import '../models/anime.dart';

class AnimeDatabase {
  static List<Anime> getAllAnime() {
    return [
      Anime(
        title: 'Attack on Titan',
        description:
            'Humanity fights for survival against man-eating giants called Titans. Dark, intense, and full of plot twists that will keep you on the edge of your seat.',
        genres: ['Action', 'Dark Fantasy', 'Drama'],
        type: 'action',
        setting: 'fantasy',
        tone: 'dark',
        episodes: 87,
        rating: 9.0,
        imageUrl: '🗡️',
      ),
      Anime(
        title: 'Demon Slayer',
        description:
            'A boy becomes a demon slayer to avenge his family and cure his sister. Stunning animation and emotional storytelling.',
        genres: ['Action', 'Supernatural', 'Historical'],
        type: 'action',
        setting: 'historical',
        tone: 'serious',
        episodes: 44,
        rating: 8.7,
        imageUrl: '⚔️',
      ),
      Anime(
        title: 'One Punch Man',
        description:
            'A hero who can defeat any enemy with a single punch seeks a worthy opponent. Hilarious parody of superhero tropes.',
        genres: ['Action', 'Comedy', 'Superhero'],
        type: 'action',
        setting: 'modern',
        tone: 'lighthearted',
        episodes: 24,
        rating: 8.5,
        imageUrl: '👊',
      ),
      Anime(
        title: 'My Hero Academia',
        description:
            'In a world where everyone has superpowers, a powerless boy dreams of becoming the greatest hero. Inspiring and action-packed.',
        genres: ['Action', 'Superhero', 'School'],
        type: 'action',
        setting: 'modern',
        tone: 'inspiring',
        episodes: 113,
        rating: 8.4,
        imageUrl: '🦸',
      ),
      Anime(
        title: 'Jujutsu Kaisen',
        description:
            'A high school student joins a secret organization to fight curses and save humanity. Modern, stylish supernatural action.',
        genres: ['Action', 'Supernatural', 'Dark Fantasy'],
        type: 'action',
        setting: 'modern',
        tone: 'serious',
        episodes: 47,
        rating: 8.6,
        imageUrl: '👹',
      ),
      Anime(
        title: 'Your Name',
        description:
            'Two teenagers mysteriously swap bodies and fall in love. A beautiful, emotional story about fate and connection.',
        genres: ['Romance', 'Drama', 'Supernatural'],
        type: 'romance',
        setting: 'modern',
        tone: 'inspiring',
        episodes: 1,
        rating: 8.8,
        imageUrl: '💫',
      ),
      Anime(
        title: 'Horimiya',
        description:
            'Two high school students discover each other\'s hidden sides and fall in love. Sweet, wholesome, and heartwarming.',
        genres: ['Romance', 'Slice of Life', 'School'],
        type: 'romance',
        setting: 'modern',
        tone: 'lighthearted',
        episodes: 13,
        rating: 8.2,
        imageUrl: '💕',
      ),
      Anime(
        title: 'Toradora!',
        description:
            'Two students with scary reputations help each other pursue their crushes but end up falling for each other instead.',
        genres: ['Romance', 'Comedy', 'School'],
        type: 'romance',
        setting: 'modern',
        tone: 'lighthearted',
        episodes: 25,
        rating: 8.4,
        imageUrl: '🐯',
      ),
      Anime(
        title: 'Violet Evergarden',
        description:
            'A former soldier learns about emotions and love while writing letters for others. Breathtakingly beautiful and emotional.',
        genres: ['Romance', 'Drama', 'Fantasy'],
        type: 'romance',
        setting: 'fantasy',
        tone: 'serious',
        episodes: 13,
        rating: 8.6,
        imageUrl: '💌',
      ),
      Anime(
        title: 'Spy x Family',
        description:
            'A spy, an assassin, and a telepath form a fake family for their own secret missions. Hilarious and heartwarming.',
        genres: ['Comedy', 'Action', 'Slice of Life'],
        type: 'comedy',
        setting: 'modern',
        tone: 'lighthearted',
        episodes: 25,
        rating: 8.7,
        imageUrl: '🕵️',
      ),
      Anime(
        title: 'Kaguya-sama: Love is War',
        description:
            'Two genius students refuse to confess their love first, leading to hilarious mind games and strategies.',
        genres: ['Comedy', 'Romance', 'School'],
        type: 'comedy',
        setting: 'modern',
        tone: 'lighthearted',
        episodes: 36,
        rating: 8.5,
        imageUrl: '🎭',
      ),
      Anime(
        title: 'The Disastrous Life of Saiki K.',
        description:
            'A high school student with psychic powers just wants to live a normal life. Rapid-fire comedy gold.',
        genres: ['Comedy', 'Supernatural', 'School'],
        type: 'comedy',
        setting: 'modern',
        tone: 'lighthearted',
        episodes: 120,
        rating: 8.4,
        imageUrl: '🔮',
      ),
      Anime(
        title: 'Fullmetal Alchemist: Brotherhood',
        description:
            'Two brothers search for the Philosopher\'s Stone to restore their bodies. Epic adventure with deep themes.',
        genres: ['Fantasy', 'Adventure', 'Drama'],
        type: 'adventure',
        setting: 'fantasy',
        tone: 'serious',
        episodes: 64,
        rating: 9.1,
        imageUrl: '⚗️',
      ),
      Anime(
        title: 'Made in Abyss',
        description:
            'A girl and her robot friend explore a mysterious abyss. Cute art style hiding a dark, gripping story.',
        genres: ['Fantasy', 'Adventure', 'Dark'],
        type: 'adventure',
        setting: 'fantasy',
        tone: 'dark',
        episodes: 25,
        rating: 8.7,
        imageUrl: '🕳️',
      ),
      Anime(
        title: 'Mushoku Tensei',
        description:
            'A man reincarnates in a fantasy world and gets a second chance at life. Beautiful world-building and character growth.',
        genres: ['Fantasy', 'Adventure', 'Isekai'],
        type: 'adventure',
        setting: 'fantasy',
        tone: 'serious',
        episodes: 23,
        rating: 8.4,
        imageUrl: '🌍',
      ),
      Anime(
        title: 'Steins;Gate',
        description:
            'A group of friends accidentally invent time travel and must deal with the consequences. Mind-bending thriller.',
        genres: ['Sci-Fi', 'Thriller', 'Drama'],
        type: 'scifi',
        setting: 'scifi',
        tone: 'serious',
        episodes: 24,
        rating: 9.1,
        imageUrl: '⏰',
      ),
      Anime(
        title: 'Cyberpunk: Edgerunners',
        description:
            'A street kid tries to survive in a futuristic city dominated by technology and body modification. Stylish and intense.',
        genres: ['Sci-Fi', 'Action', 'Drama'],
        type: 'action',
        setting: 'scifi',
        tone: 'dark',
        episodes: 10,
        rating: 8.3,
        imageUrl: '🤖',
      ),
      Anime(
        title: 'Psycho-Pass',
        description:
            'In a future where a system judges people\'s criminal potential, detectives hunt those deemed dangerous. Dystopian thriller.',
        genres: ['Sci-Fi', 'Thriller', 'Psychological'],
        type: 'scifi',
        setting: 'scifi',
        tone: 'dark',
        episodes: 41,
        rating: 8.3,
        imageUrl: '👁️',
      ),
      Anime(
        title: 'A Place Further Than The Universe',
        description:
            'Four girls embark on an adventure to Antarctica. Inspiring story about friendship and chasing dreams.',
        genres: ['Slice of Life', 'Adventure', 'Drama'],
        type: 'sliceoflife',
        setting: 'modern',
        tone: 'inspiring',
        episodes: 13,
        rating: 8.5,
        imageUrl: '🐧',
      ),
      Anime(
        title: 'March Comes in Like a Lion',
        description:
            'A professional shogi player struggles with loneliness and depression but finds warmth through new friendships.',
        genres: ['Slice of Life', 'Drama', 'Sports'],
        type: 'sliceoflife',
        setting: 'modern',
        tone: 'serious',
        episodes: 44,
        rating: 8.4,
        imageUrl: '🦁',
      ),
      Anime(
        title: 'Haikyuu!!',
        description:
            'A short boy with big dreams joins his school volleyball team. Incredibly hype and inspiring sports anime.',
        genres: ['Sports', 'School', 'Comedy'],
        type: 'sports',
        setting: 'modern',
        tone: 'inspiring',
        episodes: 85,
        rating: 8.7,
        imageUrl: '🏐',
      ),
      Anime(
        title: 'Blue Lock',
        description:
            'Strikers compete in a brutal program to become Japan\'s greatest soccer player. Intense and competitive.',
        genres: ['Sports', 'Psychological', 'Drama'],
        type: 'sports',
        setting: 'modern',
        tone: 'serious',
        episodes: 24,
        rating: 8.2,
        imageUrl: '⚽',
      ),
      Anime(
        title: 'Death Note',
        description:
            'A student finds a notebook that kills anyone whose name is written in it. Cat and mouse psychological thriller.',
        genres: ['Psychological', 'Thriller', 'Supernatural'],
        type: 'thriller',
        setting: 'modern',
        tone: 'dark',
        episodes: 37,
        rating: 9.0,
        imageUrl: '📓',
      ),
      Anime(
        title: 'Monster',
        description:
            'A doctor saves a boy who grows up to be a serial killer. Dark, mature psychological thriller.',
        genres: ['Psychological', 'Thriller', 'Drama'],
        type: 'thriller',
        setting: 'modern',
        tone: 'dark',
        episodes: 74,
        rating: 8.7,
        imageUrl: '🎭',
      ),
    ];
  }

  static List<Anime> getRecommendations(
      Map<String, String> userPreferences, int count) {
    List<Anime> allAnime = getAllAnime();

    List<MapEntry<Anime, int>> scoredAnime = allAnime.map((anime) {
      int score = anime.calculateMatchScore(userPreferences);
      return MapEntry(anime, score);
    }).toList();

    scoredAnime.sort((a, b) => b.value.compareTo(a.value));

    return scoredAnime.take(count).map((entry) => entry.key).toList();
  }
}