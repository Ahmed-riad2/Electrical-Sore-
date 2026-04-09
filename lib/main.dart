import 'package:electronics_store/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:device_preview/device_preview.dart'; // 1. IMPORT DEVICE PREVIEW
import 'presentation/login_screen.dart';
void main() {
  // 2. WRAP EVERYTHING IN DEVICE PREVIEW
  runApp(
    DevicePreview(
      enabled: true, // This turns the tool on
      // Notice we still have our Riverpod ProviderScope wrapping the app!
      builder: (context) => const ProviderScope(child: MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 3. ADD THESE TWO LINES FOR DEVICE PREVIEW TO CONTROL THE APP
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      
      title: 'Electronics Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}