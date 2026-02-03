# 🎌 Anime Finder - Personalized Anime Recommendation Quiz

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Material_Design-757575?style=for-the-badge&logo=material-design&logoColor=white" />
</div>

## 📖 About The Project

**Anime Finder** is an interactive mobile application that recommends anime based on your personal preferences, similar to how Akinator guesses characters. Instead of asking you to think of a specific anime, the app asks you about your preferences and uses a smart matching algorithm to suggest the perfect anime for you!

### ✨ Key Features

- 🎯 **Smart Recommendation System** - Matching algorithm that scores anime based on multiple preference factors
- 🎨 **Beautiful UI/UX** - Dark mode aesthetic with smooth animations and gradient backgrounds
- 📱 **5 Strategic Questions** - Carefully designed questions covering genre, setting, tone, length, and popularity
- 🗄️ **Curated Database** - 25+ popular and hidden gem anime across all major genres
- 🔄 **Dynamic Flow** - Progress tracking, back navigation, and smooth transitions
- 📊 **Top 5 Recommendations** - Shows your best matches with detailed information
- 💾 **No Backend Required** - All matching logic runs locally on device

## 🎮 How It Works

### The Algorithm

The app uses a **weighted scoring system** to match users with anime:

```dart
Match Score = 
  Genre Match (40 points) +
  Setting Match (25 points) +
  Tone Match (20 points) +
  Length Preference (10 points) +
  Popularity Preference (5 points)
```

Higher scores indicate better matches, and the top 5 highest-scoring anime are presented as recommendations.

### Question Flow

1. **Genre Preference** - Action, Romance, Comedy, Thriller, Adventure, Sci-Fi, Slice of Life, or Sports
2. **Setting** - Modern, Fantasy, Sci-Fi, or Historical
3. **Tone** - Dark, Serious, Lighthearted, or Inspiring
4. **Length** - Short (12-13 eps), Medium (24-26 eps), Long (50+ eps), or Any
5. **Popularity** - Popular hits, Hidden gems, or Any

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- An emulator or physical device

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/anime-quiz-app.git
   cd anime-quiz-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Screenshots

### Welcome Screen
The app greets users with a beautiful gradient background and explains the concept.

### Quiz Flow
Users answer 5 questions with smooth animations and progress tracking.

### Results Screen
Shows top 5 matched anime with ratings, episode counts, and descriptions.

### Detail Screen
Provides comprehensive information about each recommended anime.

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point and theme configuration
├── models/
│   ├── anime.dart              # Anime data model with matching algorithm
│   └── question.dart           # Question and Answer models
├── data/
│   ├── anime_database.dart     # 25+ anime with detailed metadata
│   └── question_database.dart  # 5 carefully crafted questions
└── screens/
    ├── welcome_screen.dart     # Landing page with app introduction
    ├── quiz_screen.dart        # Question flow with animations
    ├── results_screen.dart     # Top 5 recommendations display
    └── anime_detail_screen.dart # Detailed anime information
```

## 🎨 Design Choices

### Color Scheme
- **Primary**: Deep Purple - Represents the anime/entertainment theme
- **Dark Mode**: Provides a modern, immersive experience
- **Gradient Backgrounds**: Creates visual depth and engagement

### UX Decisions
- **Back Navigation**: Users can review and change previous answers
- **Progress Indicator**: Linear progress bar shows completion status
- **Animations**: Fade and slide transitions between questions
- **Card Design**: Material Design cards with rounded corners and elevation

## 🧠 Technical Highlights

### State Management
- Uses **StatefulWidget** for dynamic UI updates
- Preserves user preferences in a `Map<String, String>`
- Animation controllers for smooth transitions

### Algorithm Implementation
The `calculateMatchScore()` method in the Anime model demonstrates:
- Object-oriented design principles
- Weighted scoring logic
- Flexible matching criteria

### Code Quality
- Clean, well-documented code
- Separation of concerns (models, data, screens)
- Reusable widget components
- Null-safe Dart code

## 🔮 Future Enhancements

Potential features for future versions:

- [ ] **User Accounts** - Save watch history and preferences
- [ ] **API Integration** - Fetch anime data from MyAnimeList API
- [ ] **Watchlist Feature** - Track anime you want to watch
- [ ] **Rating System** - Rate recommendations to improve accuracy
- [ ] **Social Sharing** - Share results with friends
- [ ] **More Questions** - Add optional detailed questions for better matches
- [ ] **Advanced Filters** - Filter by year, studio, or specific genres
- [ ] **Dark/Light Theme Toggle** - User preference for theme
- [ ] **Localization** - Multi-language support
- [ ] **Anime Images** - Real poster images instead of emojis

## 📚 What I Learned

Building this project taught me:

1. **Flutter State Management** - Managing complex state across multiple screens
2. **Animations** - Creating smooth, professional transitions
3. **Algorithm Design** - Implementing a weighted matching system
4. **UI/UX Design** - Creating an engaging, intuitive user experience
5. **Data Modeling** - Structuring data for efficient matching
6. **Navigation** - Managing navigation flow with back button support
7. **Material Design** - Following Google's design principles

## 🤝 Contributing

Contributions are welcome! Feel free to:

1. Fork the project
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your Name](https://linkedin.com/in/yourprofile)
- Email: your.email@example.com

## 🙏 Acknowledgments

- Anime data and descriptions inspired by MyAnimeList
- Flutter team for the amazing framework
- Material Design for the design guidelines
- The anime community for inspiration

---

<div align="center">
  Made with ❤️ and Flutter
  
  ⭐ Star this repo if you like it!
</div>
