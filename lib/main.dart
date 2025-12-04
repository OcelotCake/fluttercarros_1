import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/car_service.dart';
import 'screens/Home_screen.dart';

void main() {
  runApp(const MyApp());
}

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
        home: const HomeScreen(), // Direct to home screen - NO SPLASH
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}