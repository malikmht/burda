import 'package:burda/screens/home_screen.dart';
import 'package:easy_splash_screen/easy_splash_screen.dart';
//import 'package:flame_splash_screen/flame_splash_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return EasySplashScreen(
      logo: Image.asset(
          'assets/images/splash.jpg'),
      logoWidth: 200,
      title: const Text(
        "Burda Apps",
        style: TextStyle(
          fontSize: 38,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.grey.shade400,
      showLoader: true,
      loadingText: const Text("ِ  فَمَبْلَغُ الْعِلْمِ فِيهِ اَنَّهُ بَشَرٌ   وَاَنَّهُ خَيْرُ خَلْقِ اللهِ كُلِّهِم "),
      navigator: const HomeScreen(),
      durationInSeconds: 5,
    );
   /* return Scaffold(
      body: FlameSplashScreen(
        showBefore: (BuildContext context) {
          return const Text('Before logo');
        },
        showAfter: (BuildContext context) {
          return const Text('After logo');
        },
        theme: FlameSplashTheme.white,
        onFinish: (context) => Navigator.pushReplacement<void, void>(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        ),
      ),
    );*/
  }
}
