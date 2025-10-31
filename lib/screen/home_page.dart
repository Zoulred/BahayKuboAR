import 'package:ar_capstone2/screen/LoginRegister.dart'
    show LoginRegisterScreen;
import 'package:flutter/material.dart';
import 'package:ar_capstone2/screen/ar_activity_page.dart';
import 'package:ar_capstone2/screen/watchtuts.dart';
import 'package:ar_capstone2/screen/ar_games_page.dart';
import 'package:ar_capstone2/screen/ar_quiz_page.dart';
import 'package:ar_capstone2/screen/ar_activity_3d.dart';

class HomePage extends StatefulWidget {
  final Map<String, dynamic> user;
  const HomePage({super.key, required this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<String> _carouselImages = [
    'assets/images/c1.png',
    'assets/images/c2.png',
    'assets/images/c3.png',
    'assets/images/c1.png',
    'assets/images/c2.png',
    'assets/images/c3.png',
  ];

  // Tutorial steps
  final List<TutorialStep> _tutorialSteps = [
    TutorialStep(
      title: 'Welcome to Bahay Kubo AR!',
      description:
          'This app helps you learn about Filipino vegetables through Augmented Reality experiences.',
      target: TutorialTarget.appBar,
    ),
    TutorialStep(
      title: 'Image Carousel',
      description:
          'Swipe down or use arrows to browse featured content. The dots show your current position.',
      target: TutorialTarget.carousel,
    ),
    TutorialStep(
      title: 'AR Features',
      description:
          'Tap on any feature card to explore different AR activities like scanning, 3D placement, quizzes, and games.',
      target: TutorialTarget.features,
    ),
    TutorialStep(
      title: 'Navigation Menu',
      description:
          'Tap the menu icon to access tutorials, about info, contact details, and logout option.',
      target: TutorialTarget.menu,
    ),
    TutorialStep(
      title: 'User Profile',
      description:
          'Tap your profile icon to view your account details and quickly logout.',
      target: TutorialTarget.profile,
    ),
  ];

  int _currentTutorialStep = 0;
  bool _showTutorial = false;
  final GlobalKey _appBarKey = GlobalKey();
  final GlobalKey _carouselKey = GlobalKey();
  final GlobalKey _featuresKey = GlobalKey();
  final GlobalKey _menuKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
    // Show tutorial on first launch (you can modify this condition)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndShowTutorial();
    });
  }

  void _checkAndShowTutorial() {
    // You can add conditions here, like checking if it's user's first time
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _showTutorial = true;
          _currentTutorialStep = 0;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 2), () {
      if (_pageController.hasClients && mounted) {
        int nextPage = _currentPage + 1;
        if (nextPage >= _carouselImages.length) {
          nextPage = 0;
        }
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
        );
        _startAutoScroll();
      }
    });
  }

  void _nextTutorialStep() {
    if (_currentTutorialStep < _tutorialSteps.length - 1) {
      setState(() {
        _currentTutorialStep++;
      });
    } else {
      setState(() {
        _showTutorial = false;
        _currentTutorialStep = 0;
      });
    }
  }

  void _previousTutorialStep() {
    if (_currentTutorialStep > 0) {
      setState(() {
        _currentTutorialStep--;
      });
    }
  }

  void _skipTutorial() {
    setState(() {
      _showTutorial = false;
      _currentTutorialStep = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        key: _appBarKey,
        title: const Text(
          'Bahay Kubo AR Experiences',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green[700],
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              key: _menuKey,
              icon: const Icon(
                Icons.menu,
                color: Colors.white,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const Icon(
                Icons.account_circle,
                color: Colors.white,
                size: 28,
              ),
              onPressed: () {
                _showProfileDialog();
              },
            ),
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    children: [
                      _buildCarouselImage(),
                      const SizedBox(height: 20),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          'Explore AR Features',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildFeaturesGrid(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              );
            },
          ),

          // Tutorial Overlay
          if (_showTutorial) _buildTutorialOverlay(),
        ],
      ),
    );
  }

  Widget _buildTutorialOverlay() {
    final currentStep = _tutorialSteps[_currentTutorialStep];

    return GestureDetector(
      onTap: _nextTutorialStep,
      child: Container(
        color: Colors.black.withOpacity(0.6),
        child: Column(
          children: [
            Expanded(
              child: Container(),
            ),
            // Tutorial content
            _buildTutorialContent(currentStep),
          ],
        ),
      ),
    );
  }

  Widget _buildTutorialContent(TutorialStep step) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            step.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            step.description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back button (only show if not on first step)
              if (_currentTutorialStep > 0)
                TextButton(
                  onPressed: _previousTutorialStep,
                  child: const Text(
                    'BACK',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else
                const SizedBox(width: 80),

              // Step indicator
              Row(
                children: List.generate(_tutorialSteps.length, (index) {
                  return Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentTutorialStep == index
                          ? Colors.green
                          : Colors.grey[300],
                    ),
                  );
                }),
              ),

              // Next/Skip button
              if (_currentTutorialStep < _tutorialSteps.length - 1)
                TextButton(
                  onPressed: _nextTutorialStep,
                  child: const Text(
                    'NEXT',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else
                TextButton(
                  onPressed: _skipTutorial,
                  child: const Text(
                    'GOT IT',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.green[700],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bahay Kubo Adventure',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.user['email'] ?? '',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Role: ${widget.user['role'] ?? ''}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('App Tutorial'),
            onTap: () {
              Navigator.pop(context);
              setState(() {
                _showTutorial = true;
                _currentTutorialStep = 0;
              });
            },
          ),
          ListTile(
            leading: const Icon(Icons.video_library),
            title: const Text('Tutorials'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const WatchTutorialsPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            onTap: () {
              Navigator.pop(context);
              _showAboutDialog();
            },
          ),
          ListTile(
            leading: const Icon(Icons.contact_mail),
            title: const Text('Contact Us'),
            onTap: () {
              Navigator.pop(context);
              _showContactDialog();
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: _logout,
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselImage() {
    return Container(
      key: _carouselKey,
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: PageView.builder(
                controller: _pageController,
                itemCount: _carouselImages.length,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemBuilder: (context, index) {
                  return Image.asset(
                    _carouselImages[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
                },
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _buildPageIndicators(),
            ),
          ),
          Positioned(
            left: 10,
            top: 0,
            bottom: 0,
            child: Container(
              height: double.infinity,
              child: IconButton(
                icon: const Icon(
                  Icons.chevron_left,
                  color: Colors.white,
                  size: 30,
                ),
                onPressed: () {
                  if (_currentPage > 0) {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),
          ),
          Positioned(
            right: 10,
            top: 0,
            bottom: 0,
            child: Container(
              height: double.infinity,
              child: IconButton(
                icon: const Icon(
                  Icons.chevron_right,
                  color: Colors.white,
                  size: 30,
                ),
                onPressed: () {
                  if (_currentPage < _carouselImages.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPageIndicators() {
    List<Widget> indicators = [];
    for (int i = 0; i < _carouselImages.length; i++) {
      indicators.add(
        Container(
          width: 8.0,
          height: 8.0,
          margin: const EdgeInsets.symmetric(horizontal: 4.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == i
                ? Colors.white
                : Colors.white.withOpacity(0.5),
          ),
        ),
      );
    }
    return indicators;
  }

  Widget _buildFeaturesGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.count(
        key: _featuresKey,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.9,
        children: [
          _buildFeatureCard(
            title: 'AR Scanner',
            description: 'Scan vegetables to learn about them',
            imagePath: 'assets/images/ar_activity.png',
            color: Colors.green[600]!,
            backgroundColor: Colors.green[50]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ARActivityPage(
                        user: widget.user)), // FIXED: Pass actual user data
              );
            },
          ),
          _buildFeatureCard(
            title: 'AR Activity 3D',
            description: 'Place vegetables in AR world',
            imagePath: 'assets/images/ar_scanner.png',
            color: Colors.orange[600]!,
            backgroundColor: Colors.orange[50]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const ARActivity3DPage()),
              );
            },
          ),
          _buildFeatureCard(
            title: 'AR Quiz',
            description: 'Test your knowledge',
            imagePath: 'assets/images/ar_quiz.png',
            color: Colors.blue[600]!,
            backgroundColor: Colors.blue[50]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ARQuizPage()),
              );
            },
          ),
          _buildFeatureCard(
            title: 'AR Games',
            description: 'Play vegetable hunt game',
            imagePath: 'assets/images/ar_activity.png',
            color: Colors.purple[600]!,
            backgroundColor: Colors.purple[50]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ARGamesPage()),
              );
            },
          ),
          _buildFeatureCard(
            title: 'Watch Tutorials',
            description: 'Learn planting techniques',
            imagePath: 'assets/images/watch_tutorials.png',
            color: Colors.purple[600]!,
            backgroundColor: Colors.purple[50]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const WatchTutorialsPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String description,
    required String imagePath,
    required Color color,
    required Color backgroundColor,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: backgroundColor,
      child: InkWell(
        onTap: onTap ??
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Opening $title...'),
                  backgroundColor: color,
                ),
              );
            },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('User Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Email: ${widget.user['email'] ?? ''}'),
            const SizedBox(height: 8),
            Text('Role: ${widget.user['role'] ?? ''}'),
            const SizedBox(height: 8),
            Text('Username: ${widget.user['username'] ?? ''}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: _logout,
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About'),
        content: const Text(
          'Bahay Kubo Adventure is an educational AR app that teaches users about traditional Filipino vegetables.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showContactDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Us'),
        content: const Text(
          'Email: contact@bahaykubo.com\nPhone: (123) 456-7890',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginRegisterScreen()),
      (route) => false,
    );
  }
}

// Tutorial Step Model
class TutorialStep {
  final String title;
  final String description;
  final TutorialTarget target;

  TutorialStep({
    required this.title,
    required this.description,
    required this.target,
  });
}

// Tutorial Target Enum
enum TutorialTarget {
  appBar,
  carousel,
  features,
  menu,
  profile,
}
