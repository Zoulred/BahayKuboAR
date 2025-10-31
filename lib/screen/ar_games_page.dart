import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ARGamesPage extends StatefulWidget {
  const ARGamesPage({super.key});

  @override
  State<ARGamesPage> createState() => _ARGamesPageState();
}

class _ARGamesPageState extends State<ARGamesPage> {
  // Game states
  bool _isGameActive = false;
  bool _isGameCompleted = false;
  String _currentDifficulty = 'easy';

  // Game stats
  int _score = 0;
  int _moves = 0;
  int _matchesFound = 0;
  int _timeElapsed = 0;
  Timer? _gameTimer;

  // Card states
  List<VegetableCard> _cards = [];
  int? _firstSelectedIndex;
  int? _secondSelectedIndex;
  bool _canClick = true;

  // Text-to-Speech
  final FlutterTts _flutterTts = FlutterTts();
  bool _isSpeaking = false;

  // Vegetable data with trivia
  final Map<String, Map<String, dynamic>> _vegetables = {
    'singkamas': {
      'name': 'Singkamas',
      'english': 'Jicama',
      'image': 'assets/images/ss.png',
      'trivia':
          'Jicama is rich in vitamin C and fiber. It can be eaten raw in salads or cooked in stir-fries.',
      'growing':
          'Jicama grows well in sandy loam soil with good drainage. It takes four to six months to mature.',
      'health':
          'Jicama helps digestion, boosts immunity, and is low in calories.'
    },
    'talong': {
      'name': 'Talong',
      'english': 'Eggplant',
      'image': 'assets/images/talong.png',
      'trivia':
          'Eggplants are technically berries and come in various colors and shapes.',
      'growing':
          'Eggplant thrives in warm climate. It requires regular watering and well-drained soil.',
      'health':
          'Eggplant is rich in antioxidants and may help control blood sugar.'
    },
    'sigarilyas': {
      'name': 'Sigarilyas',
      'english': 'Winged Bean',
      'image': 'assets/images/sigarilyas.png',
      'trivia':
          'All parts of winged bean are edible - pods, leaves, flowers, and roots.',
      'growing':
          'Winged bean is a climbing plant that needs support. It grows best in tropical climates.',
      'health':
          'Winged bean is high in protein and contains various vitamins and minerals.'
    },
    'mani': {
      'name': 'Mani',
      'english': 'Peanut',
      'image': 'assets/images/mani.png',
      'trivia': 'Peanuts grow underground and are actually legumes, not nuts.',
      'growing':
          'Peanuts require loose, well-drained soil. Harvest when leaves turn yellow.',
      'health':
          'Peanuts are a good source of protein, healthy fats, and various vitamins.'
    },
    'sitaw': {
      'name': 'Sitaw',
      'english': 'String Beans',
      'image': 'assets/images/sitaw.png',
      'trivia':
          'String beans are also known as yardlong beans due to their length.',
      'growing':
          'String beans are fast-growing climbing plants. They produce beans within sixty to seventy days.',
      'health':
          'String beans are rich in fiber, vitamin C, and folate. They help in weight management.'
    },
    'bataw': {
      'name': 'Bataw',
      'english': 'Hyacinth Bean',
      'image': 'assets/images/bataw.png',
      'trivia':
          'Bataw beans must be cooked thoroughly as raw beans can be toxic.',
      'growing':
          'Bataw is a drought-resistant vine that grows well in tropical regions.',
      'health': 'Bataw is a good source of protein and essential amino acids.'
    },
    'patani': {
      'name': 'Patani',
      'english': 'Lima Bean',
      'image': 'assets/images/patani.png',
      'trivia': 'Lima beans are named after the capital city of Peru.',
      'growing':
          'Lima beans prefer warm weather and well-drained soil. They fix nitrogen in soil.',
      'health':
          'Lima beans are high in fiber, protein, and important minerals like manganese.'
    },
    'kundol': {
      'name': 'Kundol',
      'english': 'Winter Melon',
      'image': 'assets/images/kun.png',
      'trivia': 'Winter melon can be stored for long periods, hence the name.',
      'growing':
          'Winter melon is a spreading vine that requires ample space. Harvest when mature.',
      'health':
          'Winter melon is low in calories, high in water content, and contains vitamin C.'
    },
    'patola': {
      'name': 'Patola',
      'english': 'Sponge Gourd',
      'image': 'assets/images/pat.png',
      'trivia':
          'When dried, patola becomes the loofah sponge used for bathing.',
      'growing':
          'Patola is a fast-growing vine that needs trellis support. Harvest young.',
      'health':
          'Patola is rich in vitamin A and C, helps in digestion and skin health.'
    },
    'upo': {
      'name': 'Upo',
      'english': 'Bottle Gourd',
      'image': 'assets/images/upo.png',
      'trivia':
          'Dried upo shells are used as containers, musical instruments, and crafts.',
      'growing':
          'Upo is a vigorous climber that produces large fruits. It needs strong support.',
      'health':
          'Upo is very low in calories, helps in hydration and weight loss.'
    },
    'kalabasa': {
      'name': 'Kalabasa',
      'english': 'Squash',
      'image': 'assets/images/kalabasa.png',
      'trivia':
          'Squash flowers are also edible and often used in Filipino cuisine.',
      'growing':
          'Squash is a spreading vine that produces large fruits. It is drought tolerant.',
      'health':
          'Squash is rich in beta-carotene, vitamin C, and fiber. It is good for eye health.'
    },
    'labanos': {
      'name': 'Labanos',
      'english': 'Radish',
      'image': 'assets/images/labanos.png',
      'trivia':
          'Radishes come in various colors - red, white, black, and even purple.',
      'growing':
          'Radish is a fast-growing root vegetable. Ready to harvest in three to four weeks.',
      'health':
          'Radish contains antioxidants and supports liver function and digestion.'
    },
    'mustasa': {
      'name': 'Mustasa',
      'english': 'Mustard Greens',
      'image': 'assets/images/mustasa.png',
      'trivia':
          'Mustard greens have a peppery flavor that mellows when cooked.',
      'growing':
          'Mustard greens are cool-season crops that grow quickly. They can be harvested multiple times.',
      'health':
          'Mustard greens are high in vitamins K, A, and C. They support bone and eye health.'
    },
    'sibuyas': {
      'name': 'Sibuyas',
      'english': 'Onion',
      'image': 'assets/images/sibuyas.png',
      'trivia':
          'Onions make you cry because of sulfuric compounds released when cut.',
      'growing':
          'Onions are grown from sets or seeds. They require well-drained soil and full sun.',
      'health':
          'Onions contain antioxidants and compounds with anti-inflammatory effects.'
    },
    'bawang': {
      'name': 'Bawang',
      'english': 'Garlic',
      'image': 'assets/images/bawang.png',
      'trivia':
          'Garlic has been used for both culinary and medicinal purposes for centuries.',
      'growing':
          'Garlic is planted as individual cloves. Harvest when tops begin to dry and fall over.',
      'health':
          'Garlic is known for its antimicrobial properties and cardiovascular benefits.'
    },
    'linga': {
      'name': 'Linga',
      'english': 'Sesame',
      'image': 'assets/images/linga.png',
      'trivia':
          'Sesame seeds are one of the oldest oilseed crops known to humanity.',
      'growing':
          'Sesame is a tropical plant that produces small seeds in pods.',
      'health':
          'Sesame is rich in healthy fats, protein, B vitamins, and minerals.'
    },
  };

  @override
  void initState() {
    super.initState();
    _initializeTts();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _initializeTts() async {
    try {
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.setSpeechRate(0.5);
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.0);

      _flutterTts.setStartHandler(() {
        setState(() {
          _isSpeaking = true;
        });
      });

      _flutterTts.setCompletionHandler(() {
        setState(() {
          _isSpeaking = false;
        });
      });

      _flutterTts.setErrorHandler((msg) {
        setState(() {
          _isSpeaking = false;
        });
        print("TTS Error: $msg");
      });
    } catch (e) {
      print("Error initializing TTS: $e");
    }
  }

  Future<void> _speakText(String text) async {
    try {
      if (!_isSpeaking) {
        await _flutterTts.speak(text);
      }
    } catch (e) {
      print("Error speaking text: $e");
    }
  }

  Future<void> _stopSpeaking() async {
    try {
      await _flutterTts.stop();
      setState(() {
        _isSpeaking = false;
      });
    } catch (e) {
      print("Error stopping TTS: $e");
    }
  }

  void _startGame() {
    setState(() {
      _isGameActive = true;
      _isGameCompleted = false;
      _score = 0;
      _moves = 0;
      _matchesFound = 0;
      _timeElapsed = 0;
      _cards = _generateCards();
      _firstSelectedIndex = null;
      _secondSelectedIndex = null;
      _canClick = true;
    });

    _startTimer();
  }

  void _startTimer() {
    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isGameActive && !_isGameCompleted) {
        setState(() {
          _timeElapsed++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  List<VegetableCard> _generateCards() {
    final List<VegetableCard> cards = [];
    final List<String> vegetableKeys = _vegetables.keys.toList();

    // Select vegetables based on difficulty
    int pairCount;
    switch (_currentDifficulty) {
      case 'easy':
        pairCount = 6;
        break;
      case 'medium':
        pairCount = 8;
        break;
      case 'hard':
        pairCount = 12;
        break;
      default:
        pairCount = 6;
    }

    // Shuffle and select vegetables
    vegetableKeys.shuffle();
    final selectedVegetables = vegetableKeys.take(pairCount).toList();

    // Create pairs
    for (String vegKey in selectedVegetables) {
      final vegetable = _vegetables[vegKey]!;
      cards.add(VegetableCard(
        key: ValueKey('$vegKey-1'),
        vegetableKey: vegKey,
        name: vegetable['name']!,
        english: vegetable['english']!,
        image: vegetable['image']!,
        isFlipped: false,
        isMatched: false,
      ));
      cards.add(VegetableCard(
        key: ValueKey('$vegKey-2'),
        vegetableKey: vegKey,
        name: vegetable['name']!,
        english: vegetable['english']!,
        image: vegetable['image']!,
        isFlipped: false,
        isMatched: false,
      ));
    }

    // Shuffle the cards
    cards.shuffle();
    return cards;
  }

  void _onCardTap(int index) {
    if (!_canClick ||
        _cards[index].isFlipped ||
        _cards[index].isMatched ||
        !_isGameActive ||
        index == _firstSelectedIndex) {
      return;
    }

    setState(() {
      _cards[index] = _cards[index].copyWith(isFlipped: true);

      if (_firstSelectedIndex == null) {
        _firstSelectedIndex = index;
      } else if (_secondSelectedIndex == null) {
        _secondSelectedIndex = index;
        _moves++;
        _checkForMatch();
      }
    });
  }

  void _checkForMatch() {
    _canClick = false;

    if (_cards[_firstSelectedIndex!].vegetableKey ==
        _cards[_secondSelectedIndex!].vegetableKey) {
      // Match found
      _handleMatch();
    } else {
      // No match - cards will flip back
      _handleNoMatch();
    }
  }

  void _handleMatch() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        // Update cards to matched state
        _cards[_firstSelectedIndex!] =
            _cards[_firstSelectedIndex!].copyWith(isMatched: true);
        _cards[_secondSelectedIndex!] =
            _cards[_secondSelectedIndex!].copyWith(isMatched: true);

        _matchesFound++;
        _score += 100;

        // Bonus for consecutive matches
        if (_matchesFound % 3 == 0) {
          _score += 50;
        }

        // Show trivia and speak
        _showVegetableTrivia(_cards[_firstSelectedIndex!].vegetableKey);

        // Reset selection
        _firstSelectedIndex = null;
        _secondSelectedIndex = null;
        _canClick = true;

        // Check if game is completed
        if (_matchesFound * 2 == _cards.length) {
          _endGame();
        }
      });
    });
  }

  void _handleNoMatch() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      setState(() {
        // Flip cards back to show the back side
        _cards[_firstSelectedIndex!] =
            _cards[_firstSelectedIndex!].copyWith(isFlipped: false);
        _cards[_secondSelectedIndex!] =
            _cards[_secondSelectedIndex!].copyWith(isFlipped: false);

        // Reset selection
        _firstSelectedIndex = null;
        _secondSelectedIndex = null;
        _canClick = true;
      });
    });
  }

  void _showVegetableTrivia(String vegetableKey) {
    final vegetable = _vegetables[vegetableKey]!;

    // Speak all the information: cooking/usage, growing tips, and health benefits
    final String speechText = "You found ${vegetable['name']}! "
        "Cooking and Usage: ${vegetable['trivia']} "
        "Growing tips: ${vegetable['growing']} "
        "Health benefits: ${vegetable['health']}";

    _speakText(speechText);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Expanded(
              child: Text(
                '${vegetable['name']} (${vegetable['english']})',
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                _isSpeaking ? Icons.volume_up : Icons.volume_off,
                color: Colors.green,
              ),
              onPressed:
                  _isSpeaking ? _stopSpeaking : () => _speakText(speechText),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTriviaSection('🍳 Cooking & Usage', vegetable['trivia']!),
              const SizedBox(height: 12),
              _buildTriviaSection('🌱 Growing Tips', vegetable['growing']!),
              const SizedBox(height: 12),
              _buildTriviaSection('❤️ Health Benefits', vegetable['health']!),
            ],
          ),
        ),
        actions: [
          if (_isSpeaking)
            TextButton(
              onPressed: _stopSpeaking,
              child: const Text('Stop Voice'),
            ),
          TextButton(
            onPressed: () {
              _stopSpeaking();
              Navigator.of(context).pop();
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    ).then((_) {
      // Stop speaking when dialog is dismissed
      _stopSpeaking();
    });
  }

  Widget _buildTriviaSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          content,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  void _endGame() {
    setState(() {
      _isGameCompleted = true;
      _isGameActive = false;
    });

    _gameTimer?.cancel();
    _stopSpeaking();

    // Calculate final score with time bonus
    int timeBonus = (300 - _timeElapsed) ~/ 10;
    if (timeBonus > 0) {
      _score += timeBonus * 10;
    }

    // Show game completion dialog
    Future.delayed(const Duration(milliseconds: 500), () {
      _showGameCompletionDialog();
    });
  }

  void _showGameCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text(
          'Congratulations! 🎉',
          style: TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'You completed the ${_currentDifficulty.toUpperCase()} level!',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            _buildScoreRow('Final Score', '$_score points'),
            _buildScoreRow('Time', '$_timeElapsed seconds'),
            _buildScoreRow('Moves', '$_moves moves'),
            _buildScoreRow('Matches', '$_matchesFound pairs'),
            const SizedBox(height: 16),
            const Text(
              'Great job matching all the Bahay Kubo vegetables!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.green,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _startGame(); // Restart with same difficulty
            },
            child: const Text('Play Again'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _isGameActive = false;
                _isGameCompleted = false;
              });
            },
            child: const Text('Change Level'),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
        ],
      ),
    );
  }

  void _changeDifficulty(String difficulty) {
    setState(() {
      _currentDifficulty = difficulty;
    });
  }

  Widget _buildGameHeader() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.green[700],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Match-A-Veggie: Bahay Kubo Edition',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Score', '$_score'),
              _buildStatItem('Time', '$_timeElapsed s'),
              _buildStatItem('Moves', '$_moves'),
              _buildStatItem('Matches', '$_matchesFound'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildDifficultySelector() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Difficulty:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDifficultyButton('Easy', '6 pairs', 'easy'),
              _buildDifficultyButton('Medium', '8 pairs', 'medium'),
              _buildDifficultyButton('Hard', '12 pairs', 'hard'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyButton(
      String title, String subtitle, String difficulty) {
    bool isSelected = _currentDifficulty == difficulty;
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        child: ElevatedButton(
          onPressed: () => _changeDifficulty(difficulty),
          style: ElevatedButton.styleFrom(
            backgroundColor: isSelected ? Colors.green : Colors.grey[300],
            foregroundColor: isSelected ? Colors.white : Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.white : Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameGrid() {
    // Calculate responsive grid layout
    int crossAxisCount;
    double childAspectRatio;
    double padding;

    switch (_currentDifficulty) {
      case 'easy':
        crossAxisCount = 3;
        childAspectRatio = 0.75;
        padding = 16.0;
        break;
      case 'medium':
        crossAxisCount = 4;
        childAspectRatio = 0.7;
        padding = 12.0;
        break;
      case 'hard':
        crossAxisCount = 6;
        childAspectRatio = 0.65;
        padding = 8.0;
        break;
      default:
        crossAxisCount = 3;
        childAspectRatio = 0.75;
        padding = 16.0;
    }

    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: _cards.length,
          itemBuilder: (context, index) {
            final card = _cards[index];
            return VegetableCardWidget(
              card: card,
              onTap: () => _onCardTap(index),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStartButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: _startGame,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.play_arrow),
          label: const Text(
            'Start Game',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Match-A-Veggie',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green[700],
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (_isSpeaking)
            IconButton(
              icon: const Icon(Icons.volume_up, color: Colors.white),
              onPressed: _stopSpeaking,
              tooltip: 'Stop Voice',
            ),
        ],
      ),
      body: Column(
        children: [
          _buildGameHeader(),
          if (!_isGameActive && !_isGameCompleted) _buildDifficultySelector(),
          if (_isGameActive) _buildGameGrid(),
          if (!_isGameActive && !_isGameCompleted) const Spacer(),
          if (!_isGameActive) _buildStartButton(),
          if (_isGameCompleted) ...[
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Game Completed! Final Score: $_score',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            _buildStartButton(),
          ],
        ],
      ),
    );
  }
}

class VegetableCard {
  final Key key;
  final String vegetableKey;
  final String name;
  final String english;
  final String image;
  final bool isFlipped;
  final bool isMatched;

  VegetableCard({
    required this.key,
    required this.vegetableKey,
    required this.name,
    required this.english,
    required this.image,
    required this.isFlipped,
    required this.isMatched,
  });

  VegetableCard copyWith({
    bool? isFlipped,
    bool? isMatched,
  }) {
    return VegetableCard(
      key: key,
      vegetableKey: vegetableKey,
      name: name,
      english: english,
      image: image,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}

class VegetableCardWidget extends StatelessWidget {
  final VegetableCard card;
  final VoidCallback onTap;

  const VegetableCardWidget({
    super.key,
    required this.card,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), // Reduced border radius
          color: card.isMatched
              ? Colors.green.withOpacity(0.3)
              : card.isFlipped
                  ? Colors.white
                  : Colors.green,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 2, // Reduced blur radius
              offset: const Offset(0, 1),
            ),
          ],
          border: card.isMatched
              ? Border.all(color: Colors.green, width: 1.5)
              : null, // Reduced border width
        ),
        child: card.isFlipped || card.isMatched
            ? _buildCardFront()
            : _buildCardBack(),
      ),
    );
  }

  Widget _buildCardFront() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(6.0), // Reduced padding
            child: Image.asset(
              card.image,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.eco,
                  color: Colors.green[400],
                  size: 30, // Reduced icon size
                );
              },
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(2.0), // Reduced padding
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  card.name,
                  style: const TextStyle(
                    fontSize: 10, // Reduced font size
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  card.english,
                  style: const TextStyle(
                    fontSize: 8, // Reduced font size
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCardBack() {
    return const Center(
      child: Icon(
        Icons.question_mark,
        color: Colors.white,
        size: 24, // Reduced icon size
      ),
    );
  }
}
