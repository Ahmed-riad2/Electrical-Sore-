import 'package:flutter/material.dart';
import 'login_screen.dart';
// 1. We create a simple class to hold the data for each of our 3 pages.
class OnboardingContent {
  String title;
  String description;
  IconData icon;

  OnboardingContent({required this.title, required this.description, required this.icon});
}

// 2. This is our StatefulWidget because the screen updates as we swipe.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // We need a controller to keep track of which page we are on.
  late PageController _controller;
  // An integer (number) to store the current page index (0, 1, or 2).
  int currentIndex = 0;

  // This is our list of 3 pages with their specific text and icons.
  List<OnboardingContent> contents = [
    OnboardingContent(
      title: 'Choose Products',
      description: 'Browse our massive catalog of the latest electronics and gadgets.',
      icon: Icons.devices_other,
    ),
    OnboardingContent(
      title: 'Easy Payment',
      description: 'Pay securely with your credit card or favorite digital wallet.',
      icon: Icons.payment,
    ),
    OnboardingContent(
      title: 'Fast Delivery',
      description: 'Get your electronics delivered to your door in 24 hours.',
      icon: Icons.local_shipping,
    ),
  ];

  // initState runs ONCE when the screen first opens. We set up our controller here.
  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  // dispose cleans up memory when we close the screen. Good practice!
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Column stacks things vertically. We have the swipeable pages, then the dots at the bottom.
      body: Column(
        children: [
          // Expanded forces the PageView to take up all the available space above the bottom buttons.
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: contents.length,
              // When the user swipes, this updates our currentIndex number.
              onPageChanged: (int index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (_, i) {
                return Padding(
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // The Icon
                      Icon(
                        contents[i].icon,
                        size: 150,
                        color: Colors.blueAccent,
                      ),
                      const SizedBox(height: 40),
                      // The Title
                      Text(
                        contents[i].title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // The Description
                      Text(
                        contents[i].description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          // This is the bottom section with dots and the button.
          Container(
            height: 60,
            margin: const EdgeInsets.all(40),
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
             onPressed: () {
                // If we are on the last page, go to the Login screen!
                if (currentIndex == contents.length - 1) {
                  Navigator.pushReplacement(
                    context, 
                    MaterialPageRoute(builder: (context) => const LoginScreen())
                  );
                } else {
                  // If not on the last page, just go to the next tutorial page.
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                }
              },
              // The button text changes depending on what page we are on!
              child: Text(
                currentIndex == contents.length - 1 ? "Get Started" : "Next",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          
          // The little dots at the bottom
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              contents.length,
              (index) => buildDot(index, context),
            ),
          ),
          const SizedBox(height: 40), // Bottom padding
        ],
      ),
    );
  }

  // This is a custom mini-widget we made just to draw the little dots.
  Widget buildDot(int index, BuildContext context) {
    return Container(
      height: 10,
      // If the dot is the current page, make it wider.
      width: currentIndex == index ? 25 : 10,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        // If the dot is the current page, make it blue. Otherwise, grey.
        color: currentIndex == index ? Colors.blueAccent : Colors.grey.shade300,
      ),
    );
  }
}