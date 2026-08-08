import 'package:flutter/material.dart';

import '../../../core/constants/routes.dart';
import '../../../widgets/custom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  static const id = Routes.welcome;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/assetsbackground.png.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
          child: Column(
            children: [
              const SizedBox(height: 60),
              Image.asset('assets/chat.png', height: 275),
              const SizedBox(height: 75),
              const Text(
                'Welcome to LEG DEFORMITIES',
                style: TextStyle(fontSize: 19, fontFamily: 'Schyler'),
              ),
              const SizedBox(height: 75),
              CuostmBouttn(
                text: 'LOGIN',
                ontab: () => Navigator.pushNamed(context, Routes.login),
              ),
              const SizedBox(height: 15),
              CuostmBouttn(
                color: const Color.fromARGB(255, 139, 225, 247),
                text: 'SIGNUP',
                ontab: () => Navigator.pushNamed(context, Routes.register),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
