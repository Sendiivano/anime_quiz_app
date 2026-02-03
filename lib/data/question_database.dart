import '../models/question.dart';

class QuestionDatabase {
  static List<Question> getQuestions() {
    return [
      Question(
        id: 'q1',
        question: 'What kind of story gets you most excited?',
        category: 'genre',
        answers: [
          Answer(text: 'Epic battles and intense action', value: 'action', emoji: '⚔️'),
          Answer(text: 'Romance and relationships', value: 'romance', emoji: '💕'),
          Answer(text: 'Mind games and mysteries', value: 'thriller', emoji: '🧩'),
          Answer(text: 'Laugh-out-loud comedy', value: 'comedy', emoji: '😂'),
          Answer(text: 'Grand adventures and exploration', value: 'adventure', emoji: '🗺️'),
          Answer(text: 'Futuristic technology and sci-fi', value: 'scifi', emoji: '🚀'),
          Answer(text: 'Real life and everyday moments', value: 'sliceoflife', emoji: '🌸'),
          Answer(text: 'Sports and competition', value: 'sports', emoji: '🏆'),
        ],
      ),
      Question(
        id: 'q2',
        question: 'Which setting appeals to you most?',
        category: 'setting',
        answers: [
          Answer(text: 'Modern day Japan/Real world', value: 'modern', emoji: '🏙️'),
          Answer(text: 'Fantasy worlds with magic', value: 'fantasy', emoji: '🏰'),
          Answer(text: 'Futuristic sci-fi cities', value: 'scifi', emoji: '🌃'),
          Answer(text: 'Historical/Period settings', value: 'historical', emoji: '⛩️'),
        ],
      ),
      Question(
        id: 'q3',
        question: 'What tone do you prefer?',
        category: 'tone',
        answers: [
          Answer(text: 'Dark and intense', value: 'dark', emoji: '🌑'),
          Answer(text: 'Serious and dramatic', value: 'serious', emoji: '🎭'),
          Answer(text: 'Lighthearted and fun', value: 'lighthearted', emoji: '☀️'),
          Answer(text: 'Inspiring and uplifting', value: 'inspiring', emoji: '✨'),
        ],
      ),
      Question(
        id: 'q4',
        question: 'How much time do you want to invest?',
        category: 'length',
        answers: [
          Answer(text: 'Short (12-13 episodes or movie)', value: 'short', emoji: '⏱️'),
          Answer(text: 'Medium (24-26 episodes)', value: 'medium', emoji: '⏰'),
          Answer(text: 'Long (50+ episodes)', value: 'long', emoji: '⏳'),
          Answer(text: 'Any length is fine!', value: 'any', emoji: '🌈'),
        ],
      ),
      Question(
        id: 'q5',
        question: 'Do you prefer popular hits or hidden gems?',
        category: 'popularity',
        answers: [
          Answer(text: 'Popular anime everyone knows', value: 'popular', emoji: '🔥'),
          Answer(text: 'Hidden gems and underrated shows', value: 'hidden_gem', emoji: '💎'),
          Answer(text: 'I don\'t mind either way', value: 'any', emoji: '🎲'),
        ],
      ),
    ];
  }
}