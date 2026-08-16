import 'dart:async';
import 'package:booking_app/auth/register_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> fadeAnimation;

  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: const Duration(seconds: 2),

      vsync: this,
    );

    fadeAnimation = Tween<double>(
      begin: 0,

      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));

    scaleAnimation = Tween<double>(
      begin: .8,

      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    controller.forward();

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (context) => const RegisterScreen()),
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,

        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

            colors: [Color(0xff2860F5), Color(0xff4F7CFF)],
          ),
        ),

        child: FadeTransition(
          opacity: fadeAnimation,

          child: ScaleTransition(
            scale: scaleAnimation,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Image.asset(
                  "assets/logo.png",

                  height: 140,

                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image,

                      size: 140,

                      color: Colors.white,
                    );
                  },
                ),

                const SizedBox(height: 25),

                const Text(
                  "Skin\nFirsts",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Colors.white,

                    fontSize: 40,

                    fontWeight: FontWeight.w300,

                    height: .9,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Dermatology Center",

                  style: TextStyle(
                    color: Colors.white,

                    fontSize: 12,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
