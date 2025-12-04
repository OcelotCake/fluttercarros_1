import 'package:flutter/material.dart';
import 'package:fluttercarros_1/screens/home_screen.dart';
import 'package:fluttercarros_1/screens/car_form_page.dart';
import 'package:provider/provider.dart';
import 'package:fluttercarros_1/services/car_service.dart';

// Remove the splash_screen import for now, or create the file
// import 'splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CarService(),
      child: MaterialApp(
        title: 'Car Manager',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const AppLoaderScreen(), // Simple loading screen
        routes: {
          '/home': (context) => const HomeScreen(),
          '/add-car': (context) => const CarFormPage(),
          '/edit-car': (context) => const CarFormPage(isEditing: true),
        },
      ),
    );
  }
}

// SIMPLE LOADING SCREEN - NO DEPENDENCIES
class AppLoaderScreen extends StatefulWidget {
  const AppLoaderScreen({Key? key}) : super(key: key);

  @override
  _AppLoaderScreenState createState() => _AppLoaderScreenState();
}

class _AppLoaderScreenState extends State<AppLoaderScreen> {
  @override
  void initState() {
    super.initState();
    // Load data and navigate after 2 seconds
    _loadAppData();
  }

  Future<void> _loadAppData() async {
    // Simulate loading (API calls, initializations, etc.)
    await Future.delayed(const Duration(seconds: 2));
    
    // Navigate to home screen
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade800,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo/Icon
            const Icon(
              Icons.directions_car,
              size: 100,
              color: Colors.white,
            ),
            
            const SizedBox(height: 30),
            
            // App Title
            const Text(
              'CAR MANAGER',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),
            
            const SizedBox(height: 10),
            
            // App Subtitle
            const Text(
              'Manage Your Vehicle Collection',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
                fontStyle: FontStyle.italic,
              ),
            ),
            
            const SizedBox(height: 50),
            
            // Loading Spinner
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 4,
            ),
            
            const SizedBox(height: 20),
            
            // Loading Text
            const Text(
              'Loading...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Optional: Skip Button
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
              child: const Text(
                'Skip',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Alternative: EVEN SIMPLER LOADING SCREEN
class SimpleLoader extends StatelessWidget {
  const SimpleLoader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Navigate after 1.5 seconds
    Future.delayed(const Duration(milliseconds: 1500), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated car icon
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(seconds: 1),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(
                    scale: value,
                    child: const Icon(
                      Icons.directions_car,
                      size: 80,
                      color: Colors.blue,
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 20),
            
            // Loading text with fade animation
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 800),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: const Text(
                    'Car Manager',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}