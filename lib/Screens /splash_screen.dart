import 'dart:async';
import 'dart:ui';
import 'package:eventide_ui_ux/Screens%20/sign_in_screen.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 1), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF031442),
      body: Stack(
        children: [
          Positioned(
            left: -100,
            top: -120,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  const Color(0xFFF9A825).withOpacity(0.8),
                  BlendMode.modulate,
                ),
                child: Image.asset(
                  'assets/images/ellipse_8.png',
                  width: 634,
                  height: 634,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          Positioned(
            left: 219,
            top: 183,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
              child: Image.asset(
                'assets/images/ellipse_9.png',
                width: 389,
                height: 389,
                fit: BoxFit.cover,
                color: Colors.white.withOpacity(0.3),
                colorBlendMode: BlendMode.srcATop,
              ),
            ),
          ),

          Positioned(
            left: -289,
            top: 447,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
              child: Image.asset(
                'assets/images/ellipse_10.png',
                width: 488,
                height: 488,
                fit: BoxFit.cover,
                color: Colors.white.withOpacity(0.3),
                colorBlendMode: BlendMode.srcATop,
              ),
            ),
          ),

          Positioned(
            top: 306,
            left: 0,
            width: 374,
            height: 56,
            child: Center(
              child: Text(
                'EVENTIDE',
                style: TextStyle(
                  fontFamily: 'Julius Sans One',
                  fontWeight: FontWeight.w400,
                  fontSize: 50,
                  height: 16 / 50,
                  letterSpacing: 0.1 * 50,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          Positioned(
            top: 368,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                '/ˈēvənˌtīd/ the end of the day; evening',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w300,
                  fontSize: 12,
                  height: 16 / 12,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
