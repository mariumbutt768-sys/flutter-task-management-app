import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:to_do_list_app/HomePage.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: const SplashContent(),
      nextScreen: const Homepage(),
      // Increased size to ensure both Lottie and Text fit perfectly
      splashIconSize: 450,
      duration: 4580,
      backgroundColor: Colors.white,
    );
  }
}

// Separate StatefulWidget so we can control timing:
// Lottie plays first, then once it's done, the text starts animating.
class SplashContent extends StatefulWidget {
  const SplashContent({super.key});

  @override
  State<SplashContent> createState() => _SplashContentState();
}

class _SplashContentState extends State<SplashContent> {
  bool showText = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() {
          showText = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Lottie.asset(
            'assets/splashscreen.json',
            fit: BoxFit.contain,
            repeat: false,
          ),
        ),
        const SizedBox(height: 15),
        showText
            ? AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
              'Plan It. Do It',
              textStyle:  TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2196F3),
              ),
              speed: const Duration(milliseconds: 160),
            ),
          ],
          totalRepeatCount: 1,
          isRepeatingAnimation: false,
        )
            : const SizedBox(height: 30), // reserves space so layout doesn't jump
      ],
    );
  }
}