import 'package:flutter/material.dart';
import 'dart:math';

class IdentificationQuizPage extends StatefulWidget {
  final Map<String, dynamic> user;

  const IdentificationQuizPage({super.key, required this.user});

  @override
  State<IdentificationQuizPage> createState() => _IdentificationQuizPageState();
}

class _IdentificationQuizPageState extends State<IdentificationQuizPage> {
  int currentLevel = 1;
  int currentQuestionIndex = 0;
  TextEditingController answerController = TextEditingController();
  Map<int, String?> userAnswers = {};
  bool levelCompleted = false;
  bool allLevelsCompleted = false;
  int totalScore = 0;
  Map<int, int> levelScores = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0, 7: 0};

  // Random number generator
  final Random _random = Random();

  // Level 1 Questions - Philippine History
  final List<Map<String, dynamic>> _originalLevel1Questions = [
    {
      'question':
          'He was the national hero of the Philippines who wrote "Noli Me Tangere" and "El Filibusterismo".',
      'correctAnswer': 'Jose Rizal',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'This was the first Philippine republic established in 1899 with Emilio Aguinaldo as president.',
      'correctAnswer': 'First Philippine Republic',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'The ancient writing system used in the Philippines before Spanish colonization.',
      'correctAnswer': 'Baybayin',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'This 1986 peaceful revolution ousted the Marcos regime and installed Corazon Aquino as president.',
      'correctAnswer': 'EDSA Revolution',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'The first Spanish governor-general of the Philippines who established Spanish rule.',
      'correctAnswer': 'Miguel Lopez de Legazpi',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'This battle marked the first Filipino victory against Spanish forces in 1897.',
      'correctAnswer': 'Battle of Binakayan',
      'image': 'assets/images/q6.png'
    },
    {
      'question': 'The Philippine national anthem composed by Julian Felipe.',
      'correctAnswer': 'Lupang Hinirang',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'The revolutionary society founded by Andres Bonifacio that started the Philippine Revolution.',
      'correctAnswer': 'Katipunan',
      'image': 'assets/images/q2.png'
    },
    {
      'question': 'The first president of the Commonwealth of the Philippines.',
      'correctAnswer': 'Manuel L. Quezon',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'This 1521 battle resulted in the death of Ferdinand Magellan in the Philippines.',
      'correctAnswer': 'Battle of Mactan',
      'image': 'assets/images/q4.png'
    },
  ];

  // Level 2 Questions - Filipino Literature
  final List<Map<String, dynamic>> _originalLevel2Questions = [
    {
      'question':
          'He is known as the "Father of Ilocano Literature" and wrote "Biag ni Lam-ang".',
      'correctAnswer': 'Pedro Bucaneg',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'This epic from Mindanao tells the story of Prince Bantugan.',
      'correctAnswer': 'Darangen',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'The author of the famous novel "Dekada 70" that depicts life during martial law.',
      'correctAnswer': 'Lualhati Bautista',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'This literary work by Francisco Balagtas is considered a masterpiece of Philippine literature.',
      'correctAnswer': 'Florante at Laura',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'The national epic of the Philippines from the Ilocos region.',
      'correctAnswer': 'Biag ni Lam-ang',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'He wrote the short story "How My Brother Leon Brought Home a Wife".',
      'correctAnswer': 'Manuel Arguilla',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'This poet is known for his collection "Mga Ibong Mandaragit".',
      'correctAnswer': 'Amado V. Hernandez',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'The first Filipino novel written in English.',
      'correctAnswer': 'A Child of Sorrow',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'She is known as the "Mother of Philippine Dance" and founded the Bayanihan Dance Company.',
      'correctAnswer': 'Francisca Reyes-Aquino',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'This literary form consists of four lines with seven syllables each, often expressing love or advice.',
      'correctAnswer': 'Tanaga',
      'image': 'assets/images/q11.png'
    },
  ];

  // Level 3 Questions - Philippine Geography
  final List<Map<String, dynamic>> _originalLevel3Questions = [
    {
      'question': 'This is the largest island in the Philippines.',
      'correctAnswer': 'Luzon',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'The longest river in the Philippines located in Cagayan Valley.',
      'correctAnswer': 'Cagayan River',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'This active volcano in Albay is known for its perfect cone shape.',
      'correctAnswer': 'Mayon Volcano',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'The smallest region in the Philippines, also known as the Metropolitan Manila area.',
      'correctAnswer': 'National Capital Region',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'This underground river in Palawan is one of the New 7 Wonders of Nature.',
      'correctAnswer': 'Puerto Princesa Underground River',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'The highest mountain in the Philippines located in Mindanao.',
      'correctAnswer': 'Mount Apo',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'This province is known as the "Rice Granary of the Philippines".',
      'correctAnswer': 'Nueva Ecija',
      'image': 'assets/images/q2.png'
    },
    {
      'question': 'The largest lake in the Philippines located in Laguna.',
      'correctAnswer': 'Laguna de Bay',
      'image': 'assets/images/q3.png'
    },
    {
      'question': 'This strait separates the islands of Samar and Leyte.',
      'correctAnswer': 'San Juanico Strait',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'The northernmost province of the Philippines.',
      'correctAnswer': 'Batanes',
      'image': 'assets/images/q5.png'
    },
  ];

  // Level 4 Questions - Philippine Science and Technology
  final List<Map<String, dynamic>> _originalLevel4Questions = [
    {
      'question':
          'This Filipino inventor is known for creating the amphibious tricycle.',
      'correctAnswer': 'Dominic Chung',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'She is known as the "Mother of Philippine Microbiology".',
      'correctAnswer': 'Clara Lim-Sylianco',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'This Filipino scientist developed the first single-chip video camera.',
      'correctAnswer': 'Marc Loinaz',
      'image': 'assets/images/q3.png'
    },
    {
      'question': 'The first Philippine satellite launched into space in 1996.',
      'correctAnswer': 'Agila-1',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'This Filipino engineer invented the banana ketchup.',
      'correctAnswer': 'Maria Orosa',
      'image': 'assets/images/q5.png'
    },
    {
      'question': 'The first Filipino astronaut who went to space in 1985.',
      'correctAnswer': 'Marcos Pontes',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'This Filipino scientist is known for his work on alternative fuels from coconut oil.',
      'correctAnswer': 'Josefino Comiso',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'The first science high school in the Philippines established in 1963.',
      'correctAnswer': 'Philippine Science High School',
      'image': 'assets/images/q2.png'
    },
    {
      'question': 'This Filipino inventor created the water-powered car.',
      'correctAnswer': 'Daniel Dingel',
      'image': 'assets/images/q3.png'
    },
    {
      'question': 'The national scientist known for his research on tilapia.',
      'correctAnswer': 'Rafael Guerrero',
      'image': 'assets/images/q4.png'
    },
  ];

  // Level 5 Questions - Philippine Arts and Culture
  final List<Map<String, dynamic>> _originalLevel5Questions = [
    {
      'question':
          'This traditional Filipino art form involves hand-weaving using bamboo strips.',
      'correctAnswer': 'Pabalat',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'The national dance of the Philippines that depicts courtship.',
      'correctAnswer': 'Tinikling',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'This UNESCO World Heritage site in Ilocos Sur is known for its Spanish colonial architecture.',
      'correctAnswer': 'Vigan',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'The Filipino national artist known for his abstract paintings.',
      'correctAnswer': 'Fernando Amorsolo',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'This traditional Filipino theater form combines music, dance, and drama.',
      'correctAnswer': 'Komedya',
      'image': 'assets/images/q3.png'
    },
    {
      'question': 'The national sport of the Philippines.',
      'correctAnswer': 'Arnis',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'This Filipino composer is known for creating "Maalaala Mo Kaya".',
      'correctAnswer': 'Constancio de Guzman',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'The traditional Filipino art of woodcarving from Paete, Laguna.',
      'correctAnswer': 'Taka',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'This Filipino film director is known for movies like "Himala" and "Oro, Plata, Mata".',
      'correctAnswer': 'Ishmael Bernal',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'The traditional Filipino fabric made from pineapple fibers.',
      'correctAnswer': 'Piña',
      'image': 'assets/images/q2.png'
    },
  ];

  // Level 6 Questions - Philippine Economy
  final List<Map<String, dynamic>> _originalLevel6Questions = [
    {
      'question': 'This is the official currency of the Philippines.',
      'correctAnswer': 'Philippine Peso',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'The main agricultural export of the Philippines.',
      'correctAnswer': 'Coconut',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'This government agency is responsible for economic planning and development.',
      'correctAnswer': 'National Economic and Development Authority',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'The largest shopping mall chain in the Philippines founded by Henry Sy.',
      'correctAnswer': 'SM Supermalls',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'This industry is the largest source of foreign exchange for the Philippines.',
      'correctAnswer': 'OFW Remittances',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'The first stock exchange in the Philippines established in 1927.',
      'correctAnswer': 'Philippine Stock Exchange',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'This Filipino businessman founded the Jollibee fast food chain.',
      'correctAnswer': 'Tony Tan Caktiong',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'The main rice-producing region in the Philippines.',
      'correctAnswer': 'Central Luzon',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'This government bank is the main provider of agricultural credit.',
      'correctAnswer': 'Land Bank of the Philippines',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'The first Filipino company to be listed on the New York Stock Exchange.',
      'correctAnswer': 'PLDT',
      'image': 'assets/images/q4.png'
    },
  ];

  // Level 7 Questions - Philippine Government and Politics
  final List<Map<String, dynamic>> _originalLevel7Questions = [
    {
      'question': 'The current form of government in the Philippines.',
      'correctAnswer': 'Unitary Presidential Constitutional Republic',
      'image': 'assets/images/q5.png'
    },
    {
      'question': 'The legislative branch of the Philippine government.',
      'correctAnswer': 'Congress of the Philippines',
      'image': 'assets/images/q6.png'
    },
    {
      'question': 'The first female president of the Philippines.',
      'correctAnswer': 'Corazon Aquino',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'This 1987 document serves as the supreme law of the Philippines.',
      'correctAnswer': '1987 Constitution',
      'image': 'assets/images/q2.png'
    },
    {
      'question': 'The official residence of the President of the Philippines.',
      'correctAnswer': 'Malacañang Palace',
      'image': 'assets/images/q3.png'
    },
    {
      'question': 'The national police force of the Philippines.',
      'correctAnswer': 'Philippine National Police',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'The first president of the Third Philippine Republic.',
      'correctAnswer': 'Manuel Roxas',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'This government agency is responsible for conducting elections.',
      'correctAnswer': 'Commission on Elections',
      'image': 'assets/images/q6.png'
    },
    {
      'question': 'The current vice president of the Philippines (as of 2024).',
      'correctAnswer': 'Sara Duterte',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'The Philippine Senate is located in this complex.',
      'correctAnswer': 'GSIS Building',
      'image': 'assets/images/q2.png'
    },
  ];

  // Shuffled questions that will be used in the quiz
  late List<Map<String, dynamic>> level1Questions;
  late List<Map<String, dynamic>> level2Questions;
  late List<Map<String, dynamic>> level3Questions;
  late List<Map<String, dynamic>> level4Questions;
  late List<Map<String, dynamic>> level5Questions;
  late List<Map<String, dynamic>> level6Questions;
  late List<Map<String, dynamic>> level7Questions;

  @override
  void initState() {
    super.initState();
    _shuffleAllQuestions();
  }

  void _shuffleAllQuestions() {
    level1Questions = List.from(_originalLevel1Questions);
    level1Questions.shuffle(_random);
    level2Questions = List.from(_originalLevel2Questions);
    level2Questions.shuffle(_random);
    level3Questions = List.from(_originalLevel3Questions);
    level3Questions.shuffle(_random);
    level4Questions = List.from(_originalLevel4Questions);
    level4Questions.shuffle(_random);
    level5Questions = List.from(_originalLevel5Questions);
    level5Questions.shuffle(_random);
    level6Questions = List.from(_originalLevel6Questions);
    level6Questions.shuffle(_random);
    level7Questions = List.from(_originalLevel7Questions);
    level7Questions.shuffle(_random);
  }

  // Get the sequential question number for display (Q1, Q2, Q3...)
  String _getQuestionNumber(int currentIndex) {
    int baseNumber = (currentLevel - 1) * 10;
    return 'Q${baseNumber + currentIndex + 1}';
  }

  List<Map<String, dynamic>> get currentLevelQuestions {
    switch (currentLevel) {
      case 1:
        return level1Questions;
      case 2:
        return level2Questions;
      case 3:
        return level3Questions;
      case 4:
        return level4Questions;
      case 5:
        return level5Questions;
      case 6:
        return level6Questions;
      case 7:
        return level7Questions;
      default:
        return level1Questions;
    }
  }

  int get totalQuestions => currentLevelQuestions.length;

  void _resetQuizForLevel(int level) {
    setState(() {
      currentLevel = level;
      currentQuestionIndex = 0;
      answerController.clear();
      userAnswers.clear();
      levelCompleted = false;
      _shuffleAllQuestions();
    });
  }

  void _nextLevel() {
    if (currentLevel < 7) {
      _resetQuizForLevel(currentLevel + 1);
    } else {
      setState(() {
        allLevelsCompleted = true;
      });
      _showFinalResults();
    }
  }

  void _retryLevel() {
    _resetQuizForLevel(currentLevel);
  }

  bool _checkAnswer(String userAnswer, String correctAnswer) {
    // Simple case-insensitive comparison
    return userAnswer.trim().toLowerCase() ==
        correctAnswer.trim().toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    if (allLevelsCompleted) {
      return _buildFinalResultsScreen();
    }

    if (levelCompleted) {
      return _buildLevelCompleteScreen();
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Identification Quiz',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            Text(
              'Level $currentLevel - ${_getLevelTitle(currentLevel)}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Colors.white,
              ),
            ),
          ],
        ),
        backgroundColor: _getLevelColor(currentLevel),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          color: _getLevelColor(currentLevel).withOpacity(0.1),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Level indicator
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                color: _getLevelColor(currentLevel).withOpacity(0.2),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildLevelIndicator(1, 'History'),
                      _buildLevelIndicator(2, 'Literature'),
                      _buildLevelIndicator(3, 'Geography'),
                      _buildLevelIndicator(4, 'Science'),
                      _buildLevelIndicator(5, 'Arts'),
                      _buildLevelIndicator(6, 'Economy'),
                      _buildLevelIndicator(7, 'Government'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
              // Progress indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: LinearProgressIndicator(
                  value: (currentQuestionIndex + 1) / totalQuestions,
                  backgroundColor:
                      _getLevelColor(currentLevel).withOpacity(0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(
                      _getLevelColor(currentLevel)),
                ),
              ),
              const SizedBox(height: 5),
              // Question counter
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_getLevelTitle(currentLevel)} - ${_getQuestionNumber(currentQuestionIndex)} of Q${(currentLevel * 10)}',
                      style: TextStyle(
                        fontSize: 14,
                        color: _getLevelColor(currentLevel),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Score: ${levelScores[currentLevel] ?? 0}/$totalQuestions',
                      style: TextStyle(
                        fontSize: 14,
                        color: _getLevelColor(currentLevel),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              // Question image
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: _getLevelColor(currentLevel).withOpacity(0.1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      currentLevelQuestions[currentQuestionIndex]['image'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.quiz,
                          size: 50,
                          color: _getLevelColor(currentLevel),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              // Question text - Now with sequential numbering
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  '${_getQuestionNumber(currentQuestionIndex)}. ${currentLevelQuestions[currentQuestionIndex]['question']}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: _getLevelColor(currentLevel),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 15),
              // Answer input field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: TextField(
                  controller: answerController,
                  decoration: InputDecoration(
                    labelText: 'Type your answer here...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: _getLevelColor(currentLevel),
                        width: 2,
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
              ),
              const SizedBox(height: 15),
              // Next/Submit button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: answerController.text.trim().isNotEmpty
                        ? () {
                            // Save the answer
                            userAnswers[currentQuestionIndex] =
                                answerController.text;

                            // Check if it's the last question
                            if (currentQuestionIndex < totalQuestions - 1) {
                              // Move to next question
                              setState(() {
                                currentQuestionIndex++;
                                answerController.text =
                                    userAnswers[currentQuestionIndex] ?? '';
                              });
                            } else {
                              // Show level results
                              _showLevelResults();
                            }
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _getLevelColor(currentLevel),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      currentQuestionIndex < totalQuestions - 1
                          ? 'Next →'
                          : 'Submit Level $currentLevel',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLevelCompleteScreen() {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          '${_getLevelTitle(currentLevel)} Completed!',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: _getLevelColor(currentLevel),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: _getLevelColor(currentLevel).withOpacity(0.1),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.emoji_events,
                  size: 100,
                  color: _getLevelColor(currentLevel),
                ),
                const SizedBox(height: 20),
                Text(
                  '${_getLevelTitle(currentLevel)} Completed!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: _getLevelColor(currentLevel),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'Score: ${levelScores[currentLevel]}/$totalQuestions',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${((levelScores[currentLevel]! / totalQuestions) * 100).toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 20,
                    color: _getLevelColor(currentLevel),
                  ),
                ),
                const SizedBox(height: 30),
                if (currentLevel < 7) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _nextLevel,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getLevelColor(currentLevel + 1),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        'Continue to ${_getLevelTitle(currentLevel + 1)} →',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _retryLevel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      'Retry ${_getLevelTitle(currentLevel)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'Back to Quiz Selection',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFinalResultsScreen() {
    int totalPossible = level1Questions.length +
        level2Questions.length +
        level3Questions.length +
        level4Questions.length +
        level5Questions.length +
        level6Questions.length +
        level7Questions.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Quiz Completed! 🎉',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.1),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.emoji_events,
                  size: 100,
                  color: Color.fromARGB(255, 214, 100, 12),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Congratulations! You have completed all levels.',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'Total Score: $totalScore/$totalPossible',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${((totalScore / totalPossible) * 100).toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 24,
                    color: _getScoreColor(totalScore, totalPossible),
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Level Scores:',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildLevelScoreRow(
                            1, level1Questions.length, 'History'),
                        _buildLevelScoreRow(
                            2, level2Questions.length, 'Literature'),
                        _buildLevelScoreRow(
                            3, level3Questions.length, 'Geography'),
                        _buildLevelScoreRow(
                            4, level4Questions.length, 'Science'),
                        _buildLevelScoreRow(5, level5Questions.length, 'Arts'),
                        _buildLevelScoreRow(
                            6, level6Questions.length, 'Economy'),
                        _buildLevelScoreRow(
                            7, level7Questions.length, 'Government'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'Back to Quiz Selection',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLevelIndicator(int level, String title) {
    bool isCurrent = level == currentLevel;
    bool isCompleted = levelScores[level]! > 0;
    bool isUnlocked = level == 1 || levelScores[level - 1]! > 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isCurrent
                  ? _getLevelColor(level)
                  : isCompleted
                      ? _getLevelColor(level).withOpacity(0.7)
                      : isUnlocked
                          ? Colors.grey[300]
                          : Colors.grey[200],
              shape: BoxShape.circle,
              border: isCurrent
                  ? Border.all(color: _getLevelColor(level), width: 3)
                  : null,
            ),
            child: Center(
              child: isCompleted
                  ? Icon(Icons.check, color: Colors.white, size: 20)
                  : Text(
                      '$level',
                      style: TextStyle(
                        color: isUnlocked ? Colors.black : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 9,
              color: isCurrent ? _getLevelColor(level) : Colors.grey,
              fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  String _getLevelTitle(int level) {
    switch (level) {
      case 1:
        return 'Philippine History';
      case 2:
        return 'Filipino Literature';
      case 3:
        return 'Philippine Geography';
      case 4:
        return 'Science & Technology';
      case 5:
        return 'Arts & Culture';
      case 6:
        return 'Philippine Economy';
      case 7:
        return 'Government & Politics';
      default:
        return 'Philippine History';
    }
  }

  Color _getLevelColor(int level) {
    switch (level) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.blue;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.purple;
      case 5:
        return Colors.red;
      case 6:
        return Colors.teal;
      case 7:
        return Colors.amber;
      default:
        return Colors.green;
    }
  }

  void _showLevelResults() {
    // Calculate score for current level
    int score = 0;
    for (int i = 0; i < totalQuestions; i++) {
      if (_checkAnswer(
          userAnswers[i] ?? '', currentLevelQuestions[i]['correctAnswer'])) {
        score++;
      }
    }

    // Update level score
    levelScores[currentLevel] = score;
    totalScore += score;

    // Set level completed
    setState(() {
      levelCompleted = true;
    });
  }

  void _showFinalResults() {
    int totalPossible = level1Questions.length +
        level2Questions.length +
        level3Questions.length +
        level4Questions.length +
        level5Questions.length +
        level6Questions.length +
        level7Questions.length;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Quiz Completed! 🎉'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Congratulations! You have completed all levels.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'Total Score: $totalScore/$totalPossible',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${((totalScore / totalPossible) * 100).toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 20,
                    color: _getScoreColor(totalScore, totalPossible),
                  ),
                ),
                const SizedBox(height: 20),
                _buildLevelScoreRow(1, level1Questions.length, 'History'),
                _buildLevelScoreRow(2, level2Questions.length, 'Literature'),
                _buildLevelScoreRow(3, level3Questions.length, 'Geography'),
                _buildLevelScoreRow(4, level4Questions.length, 'Science'),
                _buildLevelScoreRow(5, level5Questions.length, 'Arts'),
                _buildLevelScoreRow(6, level6Questions.length, 'Economy'),
                _buildLevelScoreRow(7, level7Questions.length, 'Government'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('View Details'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLevelScoreRow(int level, int totalQuestions, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$title:'),
          Text('${levelScores[level]}/$totalQuestions'),
        ],
      ),
    );
  }

  Color _getScoreColor(int score, int total) {
    double percentage = score / total;
    if (percentage >= 0.8) {
      return Colors.green;
    } else if (percentage >= 0.6) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }
}
