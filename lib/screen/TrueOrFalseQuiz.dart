import 'package:flutter/material.dart';
import 'dart:math';

class TrueOrFalseQuizPage extends StatefulWidget {
  final Map<String, dynamic> user;

  const TrueOrFalseQuizPage({super.key, required this.user});

  @override
  State<TrueOrFalseQuizPage> createState() => _TrueOrFalseQuizPageState();
}

class _TrueOrFalseQuizPageState extends State<TrueOrFalseQuizPage> {
  int currentLevel = 1;
  int currentQuestionIndex = 0;
  String? selectedOption;
  Map<int, String?> userAnswers = {};
  bool levelCompleted = false;
  bool allLevelsCompleted = false;
  int totalScore = 0;
  Map<int, int> levelScores = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0, 7: 0};

  // Random number generator
  final Random _random = Random();

  // Original Level 1 Questions - Bahay Kubo (1-10)
  final List<Map<String, dynamic>> _originalLevel1Questions = [
    {
      'question':
          'The Bahay Kubo is known as the traditional Filipino house made mostly from natural materials.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'The Bahay Kubo is originally influenced by Western architecture.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'The open windows and elevated design of the Bahay Kubo help reduce heat and improve air flow.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'The walls of a Bahay Kubo are usually made from glass and steel.',
      'correctAnswer': 'False',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'The Bahay Kubo design promotes harmony with nature and the environment.',
      'correctAnswer': 'True',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'The roof of the Bahay Kubo is steeply pitched to help rainwater flow easily.',
      'correctAnswer': 'True',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'The Bahay Kubo does not use nails or screws; it often uses bamboo ties and ropes.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'The Bahay Kubo cannot withstand strong winds or floods.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'The Bahay Kubo encourages sustainable living through the use of renewable resources.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'The Bahay Kubo is only found in Luzon and not in Visayas or Mindanao.',
      'correctAnswer': 'False',
      'image': 'assets/images/q4.png'
    },
  ];

  // Original Level 2 Questions - Augmented Reality (AR) and Technology (11-20)
  final List<Map<String, dynamic>> _originalLevel2Questions = [
    {
      'question':
          'Augmented Reality (AR) adds computer-generated images or information to the real world using a device.',
      'correctAnswer': 'True',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'AR is completely the same as Virtual Reality (VR).',
      'correctAnswer': 'False',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'TVL ICT students can create educational AR content using mobile apps and coding.',
      'correctAnswer': 'True',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'AR can be used to design interactive Bahay Kubo models for architecture learning.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'AR cannot be applied to agricultural studies.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'With AR, students can scan pictures of vegetables and see their nutritional values instantly.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'AR can make learning about healthy foods more interesting and visual.',
      'correctAnswer': 'True',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'AR only works on expensive and professional devices.',
      'correctAnswer': 'False',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'Teachers can use AR to demonstrate how a vegetable grows from seed to harvest.',
      'correctAnswer': 'True',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'Augmented Reality is not beneficial to any of the TVL strands.',
      'correctAnswer': 'False',
      'image': 'assets/images/q11.png'
    },
  ];

  // Original Level 3 Questions - Vegetable Nutrition (21-30)
  final List<Map<String, dynamic>> _originalLevel3Questions = [
    {
      'question':
          'Vegetables from the Bahay Kubo song provide essential nutrients for the human body.',
      'correctAnswer': 'True',
      'image': 'assets/images/q2.png'
    },
    {
      'question': 'Talong (eggplant) is a good source of protein like meat.',
      'correctAnswer': 'False',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'Kalabasa (squash) helps improve eyesight because it contains Vitamin A.',
      'correctAnswer': 'True',
      'image': 'assets/images/q4.png'
    },
    {
      'question': 'Kangkong is rich in iron, which is good for the blood.',
      'correctAnswer': 'True',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'Tomatoes contain Vitamin C and lycopene, which help strengthen the immune system.',
      'correctAnswer': 'True',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'Eating vegetables regularly can reduce the risk of diseases.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Malunggay leaves are low in nutrients and are mostly used as decoration.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'TVL students in Home Economics can apply nutrition knowledge to plan healthy menus.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'Using AR to identify nutrients in vegetables helps make nutrition learning more engaging.',
      'correctAnswer': 'True',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'Combining traditional farming practices with modern technology like AR is not possible.',
      'correctAnswer': 'False',
      'image': 'assets/images/q5.png'
    },
  ];

  // Original Level 4 Questions - Farming Practices (31-40)
  final List<Map<String, dynamic>> _originalLevel4Questions = [
    {
      'question':
          'Organic farming avoids the use of synthetic pesticides and fertilizers.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question': 'Crop rotation is not important for maintaining soil health.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'Composting is a natural way to recycle organic waste into fertilizer.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'Traditional farming methods are always less efficient than modern industrial farming.',
      'correctAnswer': 'False',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'Intercropping involves growing two or more crops in proximity to promote biodiversity.',
      'correctAnswer': 'True',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'Water conservation is not a concern in traditional farming practices.',
      'correctAnswer': 'False',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'Natural pest control methods can be as effective as chemical pesticides.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Traditional farming always requires large amounts of land to be profitable.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'Seed saving is an important practice in traditional farming to preserve crop diversity.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'Modern technology has no place in traditional farming systems.',
      'correctAnswer': 'False',
      'image': 'assets/images/q4.png'
    },
  ];

  // Original Level 5 Questions - Filipino Culture and Values (41-50)
  final List<Map<String, dynamic>> _originalLevel5Questions = [
    {
      'question':
          'Bayanihan refers to the Filipino tradition of communal unity and cooperation.',
      'correctAnswer': 'True',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'Respect for elders is not an important value in Filipino culture.',
      'correctAnswer': 'False',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'The Bahay Kubo reflects the Filipino value of simplicity and harmony with nature.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Filipino culture does not value family relationships and strong family ties.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question': 'Hospitality is a well-known trait in Filipino culture.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'Traditional Filipino homes like the Bahay Kubo have no cultural significance.',
      'correctAnswer': 'False',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'Filipino culture values close community relationships and mutual support.',
      'correctAnswer': 'True',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'The concept of "utang na loob" or debt of gratitude is not important in Filipino society.',
      'correctAnswer': 'False',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'Traditional Filipino architecture reflects the country\'s history and cultural values.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Modern Filipino society has completely abandoned traditional cultural values.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
  ];

  // Original Level 6 Questions - Environmental Sustainability (51-60)
  final List<Map<String, dynamic>> _originalLevel6Questions = [
    {
      'question':
          'Sustainable living aims to reduce the use of Earth\'s natural resources.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Renewable energy sources include solar, wind, and hydro power.',
      'correctAnswer': 'True',
      'image': 'assets/images/q2.png'
    },
    {
      'question': 'The Bahay Kubo design is not environmentally sustainable.',
      'correctAnswer': 'False',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'Waste segregation and recycling are important practices for sustainability.',
      'correctAnswer': 'True',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'Water conservation has no impact on environmental sustainability.',
      'correctAnswer': 'False',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'Traditional building materials like bamboo are more sustainable than concrete.',
      'correctAnswer': 'True',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'Sustainable agriculture practices can help combat climate change.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Individual actions have no significant impact on environmental sustainability.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'The Bahay Kubo promotes natural ventilation, reducing the need for air conditioning.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question': 'Sustainable living is incompatible with modern lifestyles.',
      'correctAnswer': 'False',
      'image': 'assets/images/q4.png'
    },
  ];

  // Original Level 7 Questions - Modern Applications (61-70)
  final List<Map<String, dynamic>> _originalLevel7Questions = [
    {
      'question':
          'Modern technology can be integrated with traditional farming practices.',
      'correctAnswer': 'True',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'Smart farming techniques cannot increase crop yields sustainably.',
      'correctAnswer': 'False',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'Mobile apps can help farmers monitor weather conditions and crop health.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Traditional knowledge has no value in modern agricultural practices.',
      'correctAnswer': 'False',
      'image': 'assets/images/q2.png'
    },
    {
      'question':
          'Drones can be used in agriculture for crop monitoring and spraying.',
      'correctAnswer': 'True',
      'image': 'assets/images/q3.png'
    },
    {
      'question':
          'The Bahay Kubo design cannot be adapted for modern urban settings.',
      'correctAnswer': 'False',
      'image': 'assets/images/q4.png'
    },
    {
      'question':
          'Hydroponic systems can be used to grow vegetables without soil.',
      'correctAnswer': 'True',
      'image': 'assets/images/q5.png'
    },
    {
      'question':
          'Traditional and modern farming methods are mutually exclusive.',
      'correctAnswer': 'False',
      'image': 'assets/images/q6.png'
    },
    {
      'question':
          'Solar panels can be integrated into modern housing designs inspired by the Bahay Kubo.',
      'correctAnswer': 'True',
      'image': 'assets/images/q11.png'
    },
    {
      'question':
          'Technology has no role in preserving traditional cultural practices.',
      'correctAnswer': 'False',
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
    // Shuffle level 1 questions
    level1Questions = List.from(_originalLevel1Questions);
    level1Questions.shuffle(_random);

    // Shuffle level 2 questions
    level2Questions = List.from(_originalLevel2Questions);
    level2Questions.shuffle(_random);

    // Shuffle level 3 questions
    level3Questions = List.from(_originalLevel3Questions);
    level3Questions.shuffle(_random);

    // Shuffle level 4 questions
    level4Questions = List.from(_originalLevel4Questions);
    level4Questions.shuffle(_random);

    // Shuffle level 5 questions
    level5Questions = List.from(_originalLevel5Questions);
    level5Questions.shuffle(_random);

    // Shuffle level 6 questions
    level6Questions = List.from(_originalLevel6Questions);
    level6Questions.shuffle(_random);

    // Shuffle level 7 questions
    level7Questions = List.from(_originalLevel7Questions);
    level7Questions.shuffle(_random);
  }

  // Get the sequential question number for display (Q1, Q2, Q3...)
  String _getQuestionNumber(int currentIndex) {
    // Calculate the base number for the current level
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
      selectedOption = null;
      userAnswers.clear();
      levelCompleted = false;

      // Reshuffle questions when starting a new level
      _shuffleAllQuestions();
    });
  }

  void _nextLevel() {
    if (currentLevel < 7) {
      _resetQuizForLevel(currentLevel + 1);
    } else {
      // All levels completed
      setState(() {
        allLevelsCompleted = true;
      });
      _showFinalResults();
    }
  }

  void _retryLevel() {
    _resetQuizForLevel(currentLevel);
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
              'True or False Quiz',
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
                      _buildLevelIndicator(1, 'Bahay Kubo'),
                      _buildLevelIndicator(2, 'AR Tech'),
                      _buildLevelIndicator(3, 'Nutrition'),
                      _buildLevelIndicator(4, 'Farming'),
                      _buildLevelIndicator(5, 'Culture'),
                      _buildLevelIndicator(6, 'Environment'),
                      _buildLevelIndicator(7, 'Modern Apps'),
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
              // Options - True and False
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  children: [
                    _buildOption('True'),
                    const SizedBox(height: 10),
                    _buildOption('False'),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              // Next/Submit button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: selectedOption != null
                        ? () {
                            // Save the answer
                            userAnswers[currentQuestionIndex] = selectedOption;

                            // Check if it's the last question
                            if (currentQuestionIndex < totalQuestions - 1) {
                              // Move to next question
                              setState(() {
                                currentQuestionIndex++;
                                selectedOption =
                                    userAnswers[currentQuestionIndex];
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
                  color: Color.fromARGB(255, 214, 100, 12), // Gold colo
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
                            1, level1Questions.length, 'Bahay Kubo'),
                        _buildLevelScoreRow(
                            2, level2Questions.length, 'AR Technology'),
                        _buildLevelScoreRow(
                            3, level3Questions.length, 'Nutrition'),
                        _buildLevelScoreRow(
                            4, level4Questions.length, 'Farming'),
                        _buildLevelScoreRow(
                            5, level5Questions.length, 'Culture'),
                        _buildLevelScoreRow(
                            6, level6Questions.length, 'Environment'),
                        _buildLevelScoreRow(
                            7, level7Questions.length, 'Modern Apps'),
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
        return 'Bahay Kubo';
      case 2:
        return 'AR Technology';
      case 3:
        return 'Vegetable Nutrition';
      case 4:
        return 'Farming Practices';
      case 5:
        return 'Filipino Culture';
      case 6:
        return 'Environment';
      case 7:
        return 'Modern Applications';
      default:
        return 'Bahay Kubo';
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
      if (userAnswers[i] == currentLevelQuestions[i]['correctAnswer']) {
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
                _buildLevelScoreRow(1, level1Questions.length, 'Bahay Kubo'),
                _buildLevelScoreRow(2, level2Questions.length, 'AR Technology'),
                _buildLevelScoreRow(3, level3Questions.length, 'Nutrition'),
                _buildLevelScoreRow(4, level4Questions.length, 'Farming'),
                _buildLevelScoreRow(5, level5Questions.length, 'Culture'),
                _buildLevelScoreRow(6, level6Questions.length, 'Environment'),
                _buildLevelScoreRow(7, level7Questions.length, 'Modern Apps'),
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

  Widget _buildOption(String option) {
    bool isSelected = selectedOption == option;
    Color optionColor = option == 'True' ? Colors.green : Colors.red;

    return InkWell(
      onTap: () {
        setState(() {
          selectedOption = option;
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? optionColor.withOpacity(0.2) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? optionColor : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? optionColor : Colors.white,
                border: Border.all(
                  color: isSelected ? optionColor : Colors.grey[400]!,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 18,
                    )
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                option,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? optionColor : Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
