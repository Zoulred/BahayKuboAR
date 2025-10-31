import 'package:flutter/material.dart';
import 'package:ar_capstone2/services/audio_service.dart';
import 'screen/loading_screen.dart'; // Import the loading screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final AudioService _audioService = AudioService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeAudio();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _audioService.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.paused:
        _audioService.pauseBackgroundMusic();
        break;
      case AppLifecycleState.resumed:
        if (!_audioService.isPlaying) {
          _audioService.resumeBackgroundMusic();
        }
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        _audioService.pauseBackgroundMusic();
        break;
      case AppLifecycleState.hidden:
        // TODO: Handle this case.
        break;
    }
  }

  Future<void> _initializeAudio() async {
    // Wait a bit for the app to initialize
    await Future.delayed(const Duration(seconds: 1));
    await _audioService.playBackgroundMusic();
    await _audioService.setVolume(0.5); // Set to 50% volume
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bahay Kubo Adventure',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoadingScreen(
          user: {}), // Set LoadingScreen as first screen with empty user data
      debugShowCheckedModeBanner: false,
    );
  }
}
