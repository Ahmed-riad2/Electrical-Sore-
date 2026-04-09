import 'package:flutter/material.dart';
import 'onboarding_screen.dart'; // We must import the screen we are going to!

// We changed this to a StatefulWidget so it can run a Timer when it opens!
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  // initState runs EXACTLY ONCE when the screen first opens.
  @override
  void initState() {
    super.initState();
    
    // THE TIMER: Wait for 3 seconds, then execute the code inside...
    Future.delayed(const Duration(seconds: 3), () {
      // pushReplacement destroys the Splash Screen so the user can't click "Back" to see it again!
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blueAccent, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text(
              'Electronics Store',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}