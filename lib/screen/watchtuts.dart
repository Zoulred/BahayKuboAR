import 'package:flutter/material.dart';
import 'package:ar_capstone2/screen/tutorial_video_page.dart';

class WatchTutorialsPage extends StatelessWidget {
  const WatchTutorialsPage({super.key});

  @override
  Widget build(BuildContext context) {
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
        title: const Text(
          'Watch Tutorials',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green[700],
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.green[50],
          image: DecorationImage(
            image: AssetImage('assets/images/tus1.png'),
            fit: BoxFit.cover,
            opacity: 0.1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Planting Tutorials',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 66, 165, 69),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Learn how to grow different vegetables',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  children: [
                    _buildTutorialCard(
                      context: context,
                      title: 'Tomato Time!',
                      description: 'Learn how to grow tomatoes',
                      imagePath: 'assets/images/tuts1.png',
                      videoPath: 'assets/video/tutorial3tomato.mp4',
                      icon: Icons.play_circle,
                    ),
                    const SizedBox(height: 16),
                    _buildTutorialCard(
                      context: context,
                      title: 'Pechay Time!',
                      description: 'Learn how to grow pechay (bok choy)',
                      imagePath: 'assets/images/tuts2.png',
                      videoPath: 'assets/video/t2.mp4',
                      icon: Icons.play_circle,
                    ),
                    const SizedBox(height: 16),
                    _buildTutorialCard(
                      context: context,
                      title: 'Onion Time!',
                      description: 'Learn how to grow onions',
                      imagePath: 'assets/images/tuts3.png',
                      videoPath: 'assets/video/t3.mp4',
                      icon: Icons.play_circle,
                    ),
                    const SizedBox(height: 16),
                    _buildTutorialCard(
                      context: context,
                      title: 'Tomato Time!',
                      description: 'Learn how to grow tomatoes',
                      imagePath: 'assets/images/tuts1.png',
                      videoPath: 'assets/video/t2.mp4',
                      icon: Icons.play_circle,
                    ),
                    const SizedBox(height: 16),
                    _buildTutorialCard(
                      context: context,
                      title: 'Pechay Time!',
                      description: 'Learn how to grow pechay (bok choy)',
                      imagePath: 'assets/images/tuts2.png',
                      videoPath: 'assets/video/t3.mp4',
                      icon: Icons.play_circle,
                    ),
                    const SizedBox(height: 16),
                    _buildTutorialCard(
                      context: context,
                      title: 'Onion Time!',
                      description: 'Learn how to grow onions',
                      imagePath: 'assets/images/tuts3.png',
                      videoPath: 'assets/videos/onion_tutorial.mp4',
                      icon: Icons.play_circle,
                    ),
                    const SizedBox(height: 16),
                    _buildTutorialCard(
                      context: context,
                      title: 'Eggplant Time!',
                      description: 'Learn how to grow eggplants',
                      imagePath: 'assets/images/eggplant.png',
                      videoPath: 'assets/videos/eggplant_tutorial.mp4',
                      icon: Icons.play_circle,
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

  Widget _buildTutorialCard({
    required BuildContext context,
    required String title,
    required String description,
    required String imagePath,
    required String videoPath,
    required IconData icon,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TutorialVideoPage(
                title: title,
                videoPath: videoPath,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(0, 69, 213, 74),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person,
                        size: 40,
                        color: Colors.green[700],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Icon(
                icon,
                color: Colors.green[700],
                size: 36,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
